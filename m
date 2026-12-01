Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC11606A69A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/bWLrfe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNcr-0006e5-MS; Tue, 01 Dec 2026 08:10:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNci-0006ab-FW
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:10:22 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNcf-0003ZL-JR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:10:18 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14183047d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:10:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130616; cv=none;
 d=google.com; s=arc-20260327;
 b=KQS2ARlCT3v7bwxVWNH3gf/G52UcmnpB1wbvmAX84TMm3MGX9aHEkALvgTUTh6tCSU
 NSFOwLvsR5ppfXHao+Xew0d3vQHqC0wB1O4o4P1qkb0NUJKtCwsQhbjHVkbrtXxhjyP2
 G2RT84VU8QpQeiJMmDm7ZsaxoOtgs1a/E4bK5ISEZw0tzo5+Hf1e3HbCkyEC39VtCCQ9
 qouNKVYUL3t/QCOuA4ZHtOquQ6tPIMz9JLdJpGj9FpfFjFgCFAPkR2e0FEYGPkmDCzFi
 mRInW4W9vfW+QNoWbLbQLpFySvEVqTVG1q/IkyVIRO1D6l9X+LsLnNLdVsQN95kWpfND
 89xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+Fp43KXw/HM5iXJ6uHHsVZH+lExAINBlg5vF78XWIpE=;
 fh=q217hdQA5EougQ2QQeQqaZMYsRSDdYyGrzoz06BtFGk=;
 b=T7oLrbRgiq4H1Y5bAhwl/CJx+kwbORZfvA3cKXA7B5cighz/gwTOhSgYIMzWnCYwBX
 qoHagvKLEUQufbFJqS9q4YlyZdmFQEt5n0J/V0lbqy4EICyaJ4zT0tCHy+3pq3iCXp4P
 DJRV4L375OoqLjVTUr1A5j9Ve9yXx57pe3QwAlVF9pDCAL4m1NhifzSmb1XjPu8QPp04
 PMT3wVTZMTCwwCGi5w8Pz4LkazCNtue4B4S93iAviqWDgzlTBe/fW2otp+xTw26OZXB8
 2YrJyCCE2xu2UciIiFgLXt4IeBhNjMX7e0Ip8bjPG1B7lD1BPAS07BtbCZiL6+VhBCt7
 SK9w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130616; x=1796735416; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+Fp43KXw/HM5iXJ6uHHsVZH+lExAINBlg5vF78XWIpE=;
 b=C/bWLrfeeglUlYTP47CAFkZvBGzU896DWs5Ht15tDkVbM/g/pQ/I/CIQ0l+et2rUtB
 U2rXk4weimTBn9+u7y2/VRSr1UGqC2GaW7TkAwgmyQ38tawvdisU7KEfRNUc4qljiUAR
 yKMSbbPqE+aFyZdZZhgUvnM+47DXFYcGftZ45xslsPFr6vSCFRtFssUPQ5lsoAC59VnF
 n78luDF39+Bhet+ZF7jdArMPex0BokMc25Z0ifoDTUh7KTVlNNijmfg+i4b9y/ZZ9k42
 u9ykEviQ9mk6gBXR4tIxCLOWfaW0L6zSxPEqIIoqVRsgb4rLhBgItXe6AW7hVZEYtyyo
 CwOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130616; x=1796735416;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Fp43KXw/HM5iXJ6uHHsVZH+lExAINBlg5vF78XWIpE=;
 b=yQmlrxmc7iu+ETBVsoWDK3N9EiH+aAieJQcAzPkcXOsWH084w/VphAM/J2wLFgy89+
 YUs85KhrLz8PvvbMGArb2EONSaN35VoAyiwLqup6BQQm0D/Y87hdv7XTkaBz3e7sty7c
 1T9EhEjNGH4mYvc1u6tXQXyn8MMBWA3ohsLToxfyBDR4QKpr1zIpyB3Dz7cvIhEKn1Gl
 A3GocipvMFPJYVKwM8HowCenMopHRI/qQ+DzlouXNGWUytWCC2C6wApmztZ+NK3zCMTY
 lPCoukBVNy8jOIqtka//XIJukf3m4WVvS9YABhnNfPfqxamlWirPcBHqzInfq0VksYaN
 QEow==
X-Gm-Message-State: APuU4Z+22QR/+dIOr8Rpp3muhbQf0wRn/26ErIL+fMKhoofvlK8mEp1r
 nujF3iPODLrjzZASXH01RETfQzbVD82I5JTzx6MkP5yQa+BZKxLKiDAagVwJ0Dh6CgpJjhCHVx6
 YpP/RkxtP6ovEeA0CaDwIi/RdD10GLqfu10p6yw6tVA==
X-Gm-Gg: AZFdTZeTmtPdyxu1IteYuN/28TwVSdu0Cof2Vhd/ivtC4u7bTFpL4dCjARoyVrDT/kp
 DrKKUU/S6cGQMKRYboctlnoJlh5KvDzqnT6/t8O0NfbVzrFX+VbTkLF56Uvm0CpsTsi6sOxE1iU
 Ht1P/jz9N5Q9p2TvN1/bHuTffz1EPNwFYPqP8ucQgiruB1nO7IktkmbTwcOMbFbcaG7mD46CEZ6
 C8+OmEAjnZi2lBFvdmSMPhkqg9KhwMrRDUaPLENjNZ+4k7Qlu6dUUype/VM3a0cnLQT5svZm0Wp
 JDgKBW1pe+j/jzsZ/IVEv1a6/jz5MB/YIjFXBs+dlKUI6rYNYUTpCxgS8oKH+21e9P45hEv8dPe
 Z1/UlC/6HDJW06sCS7VsIl8ecLITYSEpt2vU/8OjuTcoSb0HzBcdrBxhnz8QTfF/SVBQ=
X-Received: by 2002:a05:690e:11cf:b0:67d:c1b2:3e2c with SMTP id
 956f58d0204a3-67df42b56e7mr15088654d50.2.1796130616492; Tue, 01 Dec 2026
 05:10:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
 <20261130-fsi-resettable-v1-3-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-3-199ff0ffb3d9@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:10:06 +0800
X-Gm-Features: Aa3M54rztnbuOMnixJlGyTfoIJJxDoozzd83d5b-KF9ac03KJIHpYjOXqaJjwzk
Message-ID: <CAEUhbmWN+qsrACT+-gkQY_oKEfv7ph8J=S0c=cpkEKs+e8-b_g@mail.gmail.com>
Subject: Re: [PATCH 3/3] hw/fsi/lbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Ninad Palsule <ninad@linux.ibm.com>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Mon, Nov 30, 2026 at 7:29=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> fsi_scratchpad_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/fsi/lbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

