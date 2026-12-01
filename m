Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACC6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ul8enKhi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNWU-00078s-Ef; Tue, 01 Dec 2026 08:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNW5-0006vu-O8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:34 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNVz-0003Xf-PE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:03:28 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67ea52372f7so601336d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130201; cv=none;
 d=google.com; s=arc-20260327;
 b=DsAih+967m5B2REfQThppXS1gWMOwOn/fIX2L0sbm9iQr1E5Lt4Duds+SXG7I0Ymk0
 nUBRvA4w9vd7a6ajvGdMTdMh8DE7HI4AOGnheLJqL5uu/qOu8udRF1HYSk8r/5KW5RYl
 jF1Dx0zkmJE1B8inVWyR4uyBPVQXdMNZgou6IUvH968/BW4+E3Ytkcbnp3B88isIGM26
 nxhWLwfFXSNX35WQYKGqtb22cgkXK8qfAEmkql9KZ4m7eca7n85RkSyA5GpkSWQ2zKpQ
 muBYNYQUM1gfMEBhYKrOvYJROaaMiXYarB5BTwsDQYozC3XXesAw3wkcHgNlSYW+JGwL
 /ORQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vE0iiYZcHrdLuGY/kPscIkb0G4CQrpr+uLBES2tdzvI=;
 fh=MdTA/zFAhkhMPHiNU2QtWG9a5VeiYFlUF4qk5+GqLWk=;
 b=lF92JyhLLx/Cg8zRPiX7pnnNf1K9JT+Cj9TrXhuDDuIBioCTPAK3e3Ovo2sLp2XStS
 0lvOtI7l8IRFbhHiWF+NqsqZkvgn/zlYoAbPmZN+Xfjs09ROYaFa9qloxwPXX8PrSXdS
 8SYUak3EkQWhgOp7hMVXYoUN6YQhBNKJGEnkuln/CohdknkE/FSQJZmhagsgi0P0qJIF
 F8i/Tah3uuGWyJHityqhV3sb7DwbmDphRtoT8UKkE8JITpG2cR7CB7sGfHv6PPLe3lzi
 SYzjvzT7g0+HxyeecQ9Xtehp8ZJXoapf/dKT+B9xK7ChA/t/i+lk6N7qhwUuJ0aoKNLv
 GiYQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130201; x=1796735001; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vE0iiYZcHrdLuGY/kPscIkb0G4CQrpr+uLBES2tdzvI=;
 b=Ul8enKhiNXom+uBvHfZXaN9mzLaEeotSV911ZnD4TwniFclg7LBqEwNGM6ZFAwA0ic
 FFEhjj4X1XTw7eXfhgwF8jhX4tsnCTwRRcCZLSYpIOUE0K+J97IwpXwAN/Q7LNQUJw3C
 TNCJrZ9613LBRfj69bqoaIjpnJoIKxtjQMpsXkYbyhEu1YyDsWFI+CNOv3WjV4OcSYYR
 xnlGDfA5i2Q/QrUewRmwQL9fFbeG5F4wfMSJKK4vAcgC/W0CpfefZEIOxTWivBuG3qAZ
 97zVVm7bwygVQhSUs6hzryyq+9Z3HKmY2hOR8J2poC0f6JOktTze6XNX25ZdhNyYfjgu
 DKng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130201; x=1796735001;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vE0iiYZcHrdLuGY/kPscIkb0G4CQrpr+uLBES2tdzvI=;
 b=tAmWvkcVBotFkO12aoRY/zNbSHllsOTNjXbYZjn2IiwPzz8prry7OhaedWjbPKaP14
 /2Xbq+lv+gRUMzjWjc/dkVpFN3A7IFPQfaOrOFpX/Z3ml+n/wbxskTDrx/StRX73eRw8
 3HWR5m97U8eE5xV7I6VwBOElQx6t4whK+UiX3XwSsbXmdrPcSeulEzJRtqdSui+FXEta
 9VYSQcXhYc5YkASwjg5rdHJlAe+QKe6zxFOgZkyQdy+n9HW59s+rvThGTottucrzX6VS
 dMxTgsNPr3pXaGgvf4BhevmN6ta+FVdMGPvII0NTem3qACSOsaGbKiY5YXUE4wH1pN/1
 m2cQ==
X-Gm-Message-State: APuU4Z8dad9YwF9YyjQlpLXAuvMsAg5QyN8GiwxysKrEwk4oGNVmChE/
 lz2cAEeW9MmBIyEyb7bTbW/zJtZrOwb/KtwTi1Ofq4cNsjP7RlakFhq5bJ7GStu9im5EkJxDcAH
 1dHES/cLyjISqUjL3HaFD3PtGOXnma7s=
X-Gm-Gg: AZFdTZc7in3Wn9g8FhxbyJWZm8b2LKp5Pmgxai+0n4sLLqdVY6afFdmlRpiobUkJ5Zp
 8EqJzbpjjwoYFOkigvUNxnNtzmEozCOfhaiLsCin6/ZG23X28RBgg2BvazpjHr2qfrw2x/WUlrO
 YAgt7u4+VgZsfdZt7k/EC6/nlqovjW82R3+csmwimbXrESgBWjVf18J8eMSzRyTxa02Spthsmwj
 7tPIncHqZ6+CZMsGorXdXOLv3OoMgR7blrEr1UlxZGxsdhrHwsHYC23BrJB+/uMx+AFTImW2h6H
 Xb1BCwd1OjHHHGivZLw6HUMOHKOD2zqmqAD4aMJ1tImsgNHj4WNsvtCxH17J2OkwJ4fcTnm+UML
 F6mklXdmDI3E/1GofDpL5pCGaCORRei/mrPvvXYItJFMsxaFX1RLu7VHKYUfdXDmxmtO5SG9MGP
 KZ3BpbH1Ve3X+z
X-Received: by 2002:a53:ca0c:0:b0:67d:c878:7dea with SMTP id
 956f58d0204a3-67df4503baamr9347990d50.50.1796130200887; Tue, 01 Dec 2026
 05:03:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-2-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-2-8222931a1f92@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:03:10 +0800
X-Gm-Features: Aa3M54rNg_HMxBlP9H4lVGJ35PI3f6SIn_VFcSwVoc9Jd7OsxB5l4390A1IJrO4
Message-ID: <CAEUhbmUeyOK5y6TC46dqLAoVc6dBu2SogaKBXmSiBZAhq-c3wg@mail.gmail.com>
Subject: Re: [PATCH 2/3] hw/tpm/tpm_tis_isa: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Stefan Berger <stefanb@linux.vnet.ibm.com>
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

On Mon, Nov 30, 2026 at 7:00=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> tpm_tis_isa_reset_hold().
>
> Also drop the void return statement on tpm_tis_reset().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/tpm/tpm_tis_isa.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

