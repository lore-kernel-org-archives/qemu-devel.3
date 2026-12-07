Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22BD606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQ0o2MB2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamQ9-0004ez-8T; Mon, 07 Dec 2026 23:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dzulfikar.at@gmail.com>)
 id 1xamNb-0001QA-4B
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 23:00:41 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dzulfikar.at@gmail.com>)
 id 1xamNZ-000433-Bq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 23:00:38 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so28017835ad.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 20:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796702434; x=1797307234; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b0XwUP0c5WwSLPBRxSuD+0duK7NNAcGeRDoLXkg10IM=;
 b=EQ0o2MB2MyXdM601oXEulw+VBd25gco7b7erOCeeTKh+rQHD/D1H/s4RRldPwlv40o
 9TX87PThgcWv1HzAcxzoiCPJ5KwC6eAi75PhNKM/8z93jZJdzExUBXvPNzuIWKo1S3QO
 ZJshFm3WgsvkHQrhS1BxUD0DLsQyE3RBHZ7XEbUfyLosgrpxlylAfVJUpKnYNC68dB5z
 P+YfxbG8gTLuNTAABNhw1A9J5ScCi+mQ2x4pKenH9tibch2qtbt27C7ynvzWn49Tl6sp
 hrzwpfrYk3spYtXp338X8C+H4TxLtRq6xqCb0h6g9NQoQcgZGaBiaI7w58vo+o0Q5L6A
 xnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796702434; x=1797307234;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b0XwUP0c5WwSLPBRxSuD+0duK7NNAcGeRDoLXkg10IM=;
 b=mkItNeL0O8/6pkoi94Hsx7yZnB+TJkPCmeydxIPvycp+6a3DnsVzxgJdH1VQl1bl4Q
 FeXw6j41gOiOmDVxc1vcctZiiXOTDyxlLSYkjOkoi8qzVpaspJwGpL6RTQFG6kUflaZA
 MRz5M7vxH512tyfQc6Vh16aggXi87Md/bVr0dtmEicYM6QiZizIp+gKapKy5n2jS0zpx
 0RV/5Q9Tq2ybCiJDV3FNtsubi3yCZINr5UMyLUsBPpw/ZaZdFY1BR0ojCxey1PPVtNQd
 VszZ+KiCv4fK1AFLFYjEiutvjMuRIUY61wIkca7FT/tciziVJjtCfOMxTB7PXR6eZl9s
 EYtQ==
X-Gm-Message-State: AB4q+uHdVFUmwS8MvdP5muJ/cMQHL2eIDHcdeQIm9ww3GbNlyK81YWpf
 Bp8InIxZHxj2EnugbxRH/ypLcrcomx0dqAgOqqwYC8M4HpOD4WmFxP8utIyt6fsDyms=
X-Gm-Gg: AZFdTZfZqmWD2QvPNb/4g1wS8zmPeeBKWMsl2wpqImC8Sd9SI/qa5WY/pBv2/IUVDBw
 sQzuyGKxDd3vYNWDQimxhTxbO/JkaHx2z4BcrlyulCMKZ10FMKZnTpYmWJBu4NLPil3/0hLvLeP
 PRqeoeobAW8WFh98NackSyHwJJBxEbG7VcY5GYb66EaxwElN24f46pI66PJo+Aui0C2j6NR4zDj
 D0s7ncPD2hEvB+afWYwhlNXIrzN3sxem7Pn8xdDDXIBGRJHadNWYMHTfVGSfriBjhsJq3XNO607
 fJS9sNNzwAgM4XgsVtZDvpPSiujlTuplEF8zSjdfy3CwJ1Wgqmnk6t6NHIohdBUvySlpNm1apVh
 nCYgQ6KncTGYyG53A+5eeJ9Q5dE71qc7O2TOzke4mPRS2XlqvXt+BIxHsmZO7O1wne85fXX05QR
 nB6OAN2IxH3+252Z3Tku9RVcmubTVhZFl2gPMMsCF0N0qX/vFx42PLvxGtkdOpiKqpbtvYIccdD
 fYToPaXi5ApcaIyDqZ7W2JFqDEw5wQHyMCZ9yiGKquD1xaUpIwa2vlyR+bRHYj0rc0Pp0sCG+dB
 Rlhnk+QOpEsIjuKjZtxUtO69R6G+qjHnTfQJyZ7ciLNODZ5/pRjOlUSTwRFWgzzMjzvINaA1q+5
 DyleTVbistXpemHGeJWz33Bfasc0Adu2gKyODrXerQDz3uAvoUPxWJdr9vnPLFwyN9TxNG4qyav
 lqAvqvUqjl
X-Received: by 2002:a17:902:f64f:b0:2f3:eaae:72bd with SMTP id
 d9443c01a7336-2f3eaae7a97mr24643445ad.60.1796702433209; 
 Mon, 07 Dec 2026 20:00:33 -0800 (PST)
Received: from [127.0.0.1] ([2404:8000:1015:2af4:ccf6:17fc:74e9:e79f])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b798ef28sm60246955ad.74.2026.12.07.20.00.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 20:00:32 -0800 (PST)
From: Dzulfikar Ats Tsauri <dzulfikar.at@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>
Subject: Re: [PATCH] hw/net/can/ctucan: report fault confinement state, raise
 FCSI on enable
In-Reply-To: <CAEmBMp=RoDSKfBByo75OshYN4vK3yRgPM++yJsewBSioOb6odw@mail.gmail.com>
References: <CAEmBMp=RoDSKfBByo75OshYN4vK3yRgPM++yJsewBSioOb6odw@mail.gmail.com>
Date: Mon, 07 Dec 2026 21:52:22 +0700
Message-ID: <179665514298.4099859.4937834481422586881@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=dzulfikar.at@gmail.com; helo=mail-pl1-x62d.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DATE_IN_PAST_12_24=1.049,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping.

This patch makes the CTU CAN FD model report its fault confinement
state and raise FCSI when the controller is enabled, so the Linux
ctucanfd driver sees the controller as ERROR-ACTIVE as it does on
real hardware.

https://lore.kernel.org/qemu-devel/CAEmBMp=3DRoDSKfBByo75OshYN4vK3yRgPM++yJse=
wBSioOb6odw@mail.gmail.com/

Is there anything I should change, or anyone else I should Cc?

Thanks,
Dzulfikar

