Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701B7606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQpeOl56
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEgw-0001zG-9I; Thu, 03 Dec 2026 16:50:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <trikibadie@gmail.com>)
 id 1xZE37-0000jj-Rc
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:09:06 -0500
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <trikibadie@gmail.com>)
 id 1xZE36-00070a-Bt
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:09:05 -0500
Received: by mail-vs1-xe30.google.com with SMTP id
 ada2fe7eead31-7d2dbe5c4b0so138956137.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 13:08:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332139; cv=none;
 d=google.com; s=arc-20260327;
 b=rMj7en0umDAAcLXFxzQgTQJ5g4qC1lee036uVGLA2hhDzaq0H3iDkLI4u/JGyStzrd
 0ko04Xbz0lP1kj/Zyp5Qtz7GtZ8qza+qIU094+dCN8fgqwsDzzPMXazws5a+DnLaMayD
 /ZapF+0pUJ6rnUWdmLjVbmJhdozMUk8L+3OQ84rcjYQ6TsFf+MHBDrNNx0DyktpB5ICm
 ozPZTMyb2tEaTSQ4xHvv94Z/jcnshY4YJlqfY2E9v1fr/n8hVxb7uAsPtIxdVY8hT7xM
 ANRPVG69MGu3EaO2DUEunIMX3UxrYMYFPDGmtBo+WZmTab7GWCngi32/K108sUcrpFvL
 p/Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=w7UHUV6n3Je8WUcAHBgnYdU0OJ344UjuRVgD9DLOBlk=;
 fh=PnYt+qEB9tAfMKoqBm2xjKOFpYyFFGPudh5cVIoieJM=;
 b=HPqiVZkPa2di7+JPXGAHamuEZhj8s+PjrmRWQowMWgG4YrCCCoaVOAB3+6aEPcRKKC
 aZImO/a8c2URDW/MGjatqoqD4P2dQu1+Z77VoOElUqKN2ve5v/CJ1dTKwr2vzMp9CyUi
 QLTDWy/cUcEBI1iUUmUkZ7XurM+QKRfu0JR0FaEsKMgaKRAZXeOwKZGdnlPnwUaLVqlv
 cYpG8NCGzPhXcmJklrs3DNDnlsgjXcXEBrBxI1wUQlinagHSJQd42Jr0/nEScu0JG1tV
 YoGTC3oUavvuz/wAhmRBOmXWho0F7kIiPHOobZGuTsEU0zVVd2y/uyPwBuWQj+dybN4W
 dpSQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796332139; x=1796936939; darn=nongnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=w7UHUV6n3Je8WUcAHBgnYdU0OJ344UjuRVgD9DLOBlk=;
 b=EQpeOl56ml0WqfSKK8cVZH+PGpiXq8fBI+bKQ4aCbW9HLosacKr0fpOJKKv/rk2CEK
 qYLUTiRz0+I0hw50TMZ4oNPNNToyuYHtMDlkXNDbqrnr06UEq3oBuqIfkhGDvTd2fXoe
 Jrp48/VDV27CXx6CazjeoBvEobQfR/+7iMurSiSeH77FeVBYNlJCIT5dOoVWQPssZHFr
 HUW9CMNX9ZFEElhghTuRpEy4ED1dEBBiZQJW/Jp+Wii6mBXRWABunOX72L25efVOVqXK
 rVNAhOSLCddSXqUrQHnADPmM20og4rAMIZcTfPU/NaCxyZ3iYwOaT+sJihCVwmUWInPt
 C6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332139; x=1796936939;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w7UHUV6n3Je8WUcAHBgnYdU0OJ344UjuRVgD9DLOBlk=;
 b=GpL+mvTXpiDA5Nd39S7QVtIg0zJo6hwG+WVN8PgzkxLOZN7WxfvTHnYWLyeDG7S1xt
 nm+WXqeCj8RRlFmj1Gux+SvXNpDBNsesTVELgAoMU8sCw2IYRmK5Jd98/aGT4ghnQRLT
 etcEEuGAvqWhLV1551HIe9qC0ppNIdOefGv5rdPblqv98iKeUvMP58kPTzcoMbpG1YOa
 C2014p49v+ZYYBVgO9t069XTlKwAE0E6hmONrDLi2rIe+LmAnLRGu0XC1QIg8gno92ez
 2z+ivXlO5A+P0Cf9pbh0q5aKxn2j8Sru0bYGszO02X/inGGe4yVEuQey5+w+ZZgcKMRt
 iiRg==
X-Gm-Message-State: APuU4Z/vbVxsgbYufoOnpb+0XOKqjXQzZhYh7FvLk3/QjQguMuXcLeXf
 BZnRrPvgRvpN+I1B7+rzw1hkyAS/WtBDndxYWay/ioSr8XqF49ipODgGY9bH0tyeodO5QeeEZIw
 p/QtatHMlDAqJp+6/YCWOb7h4WUEKAll8Sw==
X-Gm-Gg: AZFdTZfDkMhPKSMEcwWIMpSpSqvnXg03zkbdG2RtVlnTAF16Yu3jWryfK9TH6D0ILUu
 5FQtGmBE7/fk0Ui9AyzTyzRjLoffHpDHvtlFGcLHxcq4VySw8KNAJw9r9iuRs1YlOaLLsFJnHGY
 8I+hmDZeWFlhnsp4K78VW1lTJ8w/wlAFNajhEIbMVUGwATWj6uCD1y/GOTvsZIcxf9fondHXCQE
 xMghbzAwrUVt58XVkzNNGSKC1qMpX4OrVoK0Cmk5+yeE6bIWRGMLbVqWEHvfTPdVFow2sWITPoB
 yd2VryS3Dm9EOOosaEssKW7bPur34X7nOwDaJvQ/8S06rE6ynd/mtTlqAzJv+a2a9I+syRoPvEf
 g16XCQcDN7gNZWyx0iIRWPXT1C7bHML4iCACx
X-Received: by 2002:a05:6102:38c6:b0:7d2:7c63:5a0a with SMTP id
 ada2fe7eead31-7d739777e73mr30470341137.23.1796332138865; Thu, 03 Dec 2026
 13:08:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Thu, 3 Dec 2026 16:08:58 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Badie Triki <trikibadie@gmail.com>
Date: Thu, 3 Dec 2026 16:08:58 -0500
X-Gm-Features: Aa3M54ot1lKa_NX2Dwz3TuFtX3ZkiBdoyOhNBi3Rsolt4Ny2rQU87Xgh2_fKRKA
Message-ID: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
Subject: Security support scope of WHPX in QEMU 11.1.4
To: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=trikibadie@gmail.com; helo=mail-vs1-xe30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 16:50:13 -0500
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello QEMU maintainers,

We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
isolated, offline Linux guest.

Could you please clarify:

- Is WHPX covered by the QEMU virtualization security support policy
in version 11.1.4?
- Is guest-to-host isolation with WHPX considered a supported security boundary?
- Are there any specific security restrictions or unsupported
configurations relevant to WHPX when using the q35 machine type and
the default separate security domain?

We intend to keep Windows VBS/HVCI enabled and exclude any TCG
fallback, guest networking and host file sharing.

Thank you for your clarification.

