Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3261C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qldOfNxk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdWoD-0002bi-LH; Tue, 15 Dec 2026 12:59:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdWoC-0002bY-IP
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:59:28 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdWoA-0007dm-UF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:59:28 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b413997581so599696a91.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797357565; x=1797962365; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dnswm7HOpejT4+NWjM/ayRGSMIZzBe8MJWZd8ipOxpE=;
 b=qldOfNxkYi3NTw9Wq228RQtrR4yzX/sTCZjLJFnBEBssUde5Vkks59MEy/trx0gkOt
 VtFtFJFU6i/jRTnauX0AUIb0OA7O86DrDeceRDjOIyxIvrT7POjaTjDqmV/vd+X8BnsK
 FMqGFEh0FFKRyrehyBWy9LPfJDjtU0OrA1YdIxeh7YuJItZA0i/MSFBYzFM6ZV7WuxS6
 nkWnUS/p6mCkpFanvYOFD3h0A4H98etLVt6bX3Sbp/DymhzE3IrdqR7nFF9bbkDWse0+
 jMnsRwW3u+zbN0w3dlMfG1oiYttl007bf/EdVqoC1oU2AT4ztFxeK1rW70XFRyr/Rvs6
 V05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797357565; x=1797962365;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dnswm7HOpejT4+NWjM/ayRGSMIZzBe8MJWZd8ipOxpE=;
 b=xs2XJrgUQrF90GTmOUuVr7bRe71qSxikbwDM097F/d6KqPjXt+2j9ZHDSubv3RCxJI
 ZsUv6P8IOi+lzZbFh2g16mK2aHRStRl3gkxCjAyAPAxZisSgeOrQCeZ57Z2f7G4+zMpR
 VSD+0Yqhg46RF/YCsYCR/YsfDiYc2mUs4wF9rWZC/S77cLAnqex8/67ZtoMOD/nnaqsC
 8VkdXU1hjvgA0FkOvnYUetsusdrIDPnCtRX0XWO0RUfpo8lgeSwWaHtKOfoL4zVvC1+a
 qVjfpUF0nDF/i1z43Mo2H6/x5axMOPX8023BXNR4DGebTGMVmCsH/2BklOMkGlBB6PWb
 zvRw==
X-Gm-Message-State: AB4q+uFuv+1/XdXnUzcCwinz3tyNzk7FjOp+vw+cR5qqA9VP7y4e8/fH
 OssWPcv/3ycvD2nP8i7295tZUqjq2IezwvhmJzmbhyLITxF9NPJjkMaoNoNT/biH3G0=
X-Gm-Gg: AZFdTZcjOZx8n0sJoJYEpRfB3+faw9cFNhoRF0kgXrHGH/fWvHZjjDzo1HgmqdrR7Ur
 oPvFJlsE39LQWEKBpxq59OjNuHRJzdIv+CjhLGcyGy/88nWh6nIM6uBHC5I9EfsmRsWCQTBEu+t
 qlPj6EJTThm76LcPBIgLqLtH5hFcEsB5ovWAZjsUO8xffTpU/DdgieQSCZihd6AXtZtJdg+cQ3e
 pLOBSkkv6qKpRlcfx+FtwHjIseActGENv/vckIipZCLPWM00uCkIVIkWkR4I/FbleXHBrXlAkcD
 giCZPe1sUoiAerCWt4lYVVTND/7i78AQVI+cIQ1z14N6lyZvqtZ0SKBWOQ2iNN2DJn0CIVG40HD
 tlg8bDqhXzE9B8m1+5cLHC+Eah4tSZ0mQqhnubdfUycvCg3BiCq79VBu4PbCTV7hQwGX6Fnfk1A
 Qya6gTnk0wcvlBRzTyCEVoSNdn7142Pr3Y3D5vRL3N8OF4+FKe8lOf1UGrrrTioTixnrBCm6g3R
 gcpvuomLazeV5em3Rx07lCyIiCFWhB5mb3G5oQNxLgh06tMtiv50MPU2J7G2TIMIDFsrbJ0iGo0
 EdiKeDTpoF8rSAC4rti8daX7xJWDfsFyhPyf2S47Mk/mYDxKFrHGu6HWVmaOSBmlCZMt
X-Received: by 2002:a17:90b:314e:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b946079068mr220847a91.28.1797357565030; 
 Tue, 15 Dec 2026 09:59:25 -0800 (PST)
Received: from [127.0.1.1] ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9457f67c1sm250689a91.2.2026.12.15.09.59.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:59:24 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org, Helge Deller <deller@gmx.de>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: Laurent Vivier <laurent@vivier.eu>, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Alex Bennée <alex.bennee@linaro.org>, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
Date: Tue, 15 Dec 2026 17:59:22 +0000
Message-ID: <179735756230.1293641.8143149842092578218@gmail.com>
In-Reply-To: <c1cc7688-5784-436d-91d8-9044782ce91c@gmx.de>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
 <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
 <c1cc7688-5784-436d-91d8-9044782ce91c@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: kpatch-send.py
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Helge,

thanks for the details.  I am not sure I follow the claim that the kernel
stores 64-bit time64_t in native format for a 32-bit task.  The kernel's
q_stime is a time64_t, but what a 32-bit task receives is struct
msqid64_ds from its arch header:

- ipc/msg.c, msgctl_stat(): p->msg_stime = msq->q_stime is unconditional,
  and inside the #ifndef CONFIG_64BIT block there is

      p->msg_stime_high = msq->q_stime >> 32;

  so a 32-bit kernel writes the time as two words.  The compat path,
  copy_compat_msqid_to_user(), fills struct compat_msqid64_ds, two
  compat_ulong_t per timestamp as well.
- For arm, that header is the asm-generic one: msg_stime and
  msg_stime_high are unsigned long, 4-byte aligned, low half first.  I
  only looked at arm and MIPS, not the other big-endian headers.
- MIPS has its own header; the __MIPSEB__ variant puts msg_stime_high
  first.

glibc matches: in a time64 build its struct msqid_ds is 8-byte aligned,
but msgctl() converts to struct kernel_msqid64_ds (two unsigned longs
per timestamp) before the syscall.

What I measured, with the repro binary (sysv-ipc-struct-be, glibc) on
9 linux-user targets: with the old 8-byte alignment, arm, mips and
mipsel fail -- IPC_STAT reports msg_qnum=3 and a shifted msg_lspid,
and on arm IPC_SET loses msg_qbytes; with the 4-byte alignment they
pass.  Five of the other six pass either way; s390x has an unrelated
failure (mode=0) in both.  The test I added (test_msg() in linux-test.c)
ran on 7 of those targets and only checks the fields after the
timestamps, so it pins the alignment, not the word order.

So could you point me to where the kernel writes the 8-byte layout for
a 32-bit task (CONFIG_64BIT=n)?  If it is the 8-byte layout, then the
asm-generic header is wrong and I will withdraw the patch; if it is
the pair of longs, v2 has the alignment a 32-bit guest expects, and the
m68k word order is the separate issue you describe -- v2 leaves it
alone (the alignment is 2 on m68k before and after), and that one is
for the m68k folks to decide.

On the header comment: the comment I wrote in v2 quotes it.  If it is
wrong and is going away, say so and I will send a v3 that drops my
comment and leaves just the alignment change.

TAKANO


