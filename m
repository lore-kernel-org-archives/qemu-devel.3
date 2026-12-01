Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C61606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNWUmkr/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNhp-0006bI-TE; Tue, 01 Dec 2026 08:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNhV-0006YH-JY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:17 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNhN-0000br-Dg
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:11 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso13271230d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:15:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130906; cv=none;
 d=google.com; s=arc-20260327;
 b=PUyNsJJ1Eb6iPiHCwm47NQXB9i4qf3s0+LR2S9QatYUOD+22lIhITP8mGQK3MsLM6d
 13vYLiRk2jVj20jx7D6WxmL22ONT3Fb6qPmdk1sxKz96174k0DdSQLhxe4BPA/2yV+xS
 Yo74ce5JypC7xPjLLStwypvcz7e1pbBVPbtrAAgj4W6Su9ejkf+18pVu7koSxmkyX5vV
 O3p5WjT1WXHUeykf6TDhPqSfoSSEC/IycFdaauAS1d6St5KhK23Sl5H1DKyrIYKzg6VZ
 HRVrAaES4XQF6Gp0KJMJiU6kPTOl7tM22rmS+Fzoj8RCbQOK2wsg2HuvAJiVFyR7rpC1
 5gpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ImkodHgdIcLzUBaOzejhHnhacJg1OfLG9z3dYaJYCGA=;
 fh=mhSG5K9OwgsUxHxPuGW0ySGPy5UqjaxL1hq29+vcmJ8=;
 b=IESaFWTqRPyVWlz5fBZgJLE4Xm/inl62LWIWa2htOZNeS2tjcKUuDP0s4sYkGTxNcL
 h/2VV2YZrbQ9xBQHMHrg++E9FesFjldkCxsghCmuNDsVnPQvP7iIuXBb2UU2D7mKyQy8
 mklDH89WXeNcIFQBgN6N2YKErSiuKlvJK0cCst983HyoG1fYhZvgPnOUDX8QQCLuJgkR
 S0IRq4WiSbglJ9vpksXjos4zYAfhbCWgZ0QfHux/TNqFXFSNnaKEqayp19NnTRArzRM0
 AorMjPfA0KxnqD9JjPf5M5hxFvPzK7+P3JDIlR5rSznxVf7t6icOd5C8tWThzEldpbZ2
 DUmw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130906; x=1796735706; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ImkodHgdIcLzUBaOzejhHnhacJg1OfLG9z3dYaJYCGA=;
 b=iNWUmkr/JhiVgQQYoiqRb27aQsuR83DFHrEinbL2cfIt7PVjG9OEuSwgTw+oZm4IAY
 JRKT70xcT5w5yDm687Mv9Kb5b6+/npmqnQ7qC9A365e63votzxz+Sc5ZnXoaEHYfdyRx
 6loJLU/7iIhOOAoVn5S857FCUNeS8Tcc3qRtAayaRmTmyOo+RYTmxqaFVw+QFtcW3Q5s
 w1RGuV+aR5HBj9GtKJzU/wQPzlplWwNaUCybBPSnpPL+5JLuv0rvzmDay9J4eY3mNWPh
 9bI3Cud/16SvVmFBy/1QyIOgnlMjEw/MHGuGIP6sbTBoAvC4DxxCBaPqz+/Fzjkkmnce
 l9iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130906; x=1796735706;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ImkodHgdIcLzUBaOzejhHnhacJg1OfLG9z3dYaJYCGA=;
 b=wutf1c7kewievDrFa1TqkDOGUKeoa58jHbKV+H8cXENFiDoOjf25rT2O2vawv9/cXY
 Nk0E/29TXSuPjK163oScsDfl6y3nPl2+R/saJe79SRsijUVoGL7vuKEB7zKUFrtN0So8
 6EhOzNS/K/NKChfeB3i0mbY3jLhKQEmPWlVYnERDVq0aS0vehjDDXrL3b3Uyk10jh7H1
 eBYxXjc0IZZpwSanijlgycBOAhWYE32ohOFU6xcezBan1WygPF84UJvraX0OjbrCyLPJ
 lxdr5f/WQr82QHl4tH3ufD1D3eO5PXO+f+sMd/zy5YHLtphDhM6EWiawq1nl9unlT6mM
 eO2w==
X-Gm-Message-State: APuU4Z/qAHVdBjm7MlRM49619ztN2oxXIEBDJfbim1qLUUEwAJ3HtOGt
 +WATNsgvNHuLE1J44K9pVx75wTj1jrCnZwNCziB0LS9X5Pc5QWolMrlcr6xj06hXJS++r/7d13Z
 FOPV++10aDHNvbVMNa9fyAde2VDRx5jE=
X-Gm-Gg: AZFdTZcJ0DtdyXqZiGdLuSBIczRRSis7+uZHZEqRjSWtC69S0WDyD09iagwmolMgVCI
 12Hw9y5KLtRRHA7dzNK3Ym3K6jQX/oZKM8hkmvkpZrqTtyVN6ATIWHGg1/vxUTXSYpxd7ZvsfQt
 zJ987DX4GQ4sye5CoJe5HhYljnCPAbrBsUDMD/fU/hf4FcbqhkB13Vipg0QxImrqOpV74LfL9xu
 Df5+MWYbOHv2JHiSkK//X7ba78PXbWj+AHTrgHZxzEYwQXDsMy7Ibp6vc4mhMJoczKFR4bvZWsy
 vV6gohtZnVUlSYueRO4FGefms2EWfiKWhE9eDgoJxK2Xc41kTC/gqyQDdv8Ya/Y6Z7FJRY/gF2Y
 esfy7UWLisFJ2PMSph3zzQ338Nyr2mOca53WnzgWMZyCnL8SKmZ/DRwFUdGZlUuDo078=
X-Received: by 2002:a05:690e:150a:b0:67b:f249:5aff with SMTP id
 956f58d0204a3-67df444f787mr12531767d50.23.1796130905537; Tue, 01 Dec 2026
 05:15:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
 <20261130-input-resettable-v1-1-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-1-e5c5893abf4f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:14:53 +0800
X-Gm-Features: Aa3M54o_9GBbFIAf9hEsE2A2mAvCHg11edwjpOdfks1hwRNLzCRmLh7rvmN2O_8
Message-ID: <CAEUhbmUqT161=PYviLQcxtNjLyXdO3duOAwOZXKvAmHMXFNa8A@mail.gmail.com>
Subject: Re: [PATCH 1/3] hw/input/adb-kbd: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:34=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> adb_kbd_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/input/adb-kbd.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

