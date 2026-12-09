Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A49606A320
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naP+HWNd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb78m-000091-BY; Tue, 08 Dec 2026 21:10:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78j-00008t-Qj
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:41 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78h-0004A4-PK
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:41 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so2910545ad.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796782238; x=1797387038; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TY/Ucey3ApeENLGeayvy3Tdioo48Mj+1WmuavJpCKwk=;
 b=naP+HWNd9LoW/LTbvuMkCefwUpVd3j3dRuf522f2mv23wGLo/gMhgwnztn28fzgYiu
 svk4B79SC7PfJMfiZ3/RAM7jnidB+Oew+wu7bi/Hz5pNiLHgtKrLmJepx1sZ/5oLrGw2
 8NJGtNMMmEJyXBKSi+W7hlnlsBGr4od3Hv7obzbhb9JVEE9LTwE8ODhVtTP1I6PjkzuR
 WSy9oeBme4bhQtaiIpF1JOAhuKd96irShAlOzdWaMwfHR54D7SVrWYzPuVuVJ3sDIpjq
 RNpWMPKT8zu/ieMarwPYc3rSlNabk9hqbrIqNeNFwbnZxBr/GsVZMNMHrBQevnQdvEQ9
 t+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796782238; x=1797387038;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TY/Ucey3ApeENLGeayvy3Tdioo48Mj+1WmuavJpCKwk=;
 b=dCK0pqz1TVRQjFKb7+xVjPSb6Nr9h4lGnI/TDlU6YSiNavfmDXaDOwcDx8Cr0/Rmz/
 SEyWhFm5bxL0ykioxn5mFlMspFrTi+JZaTQcAg+Skr+dj9IyHoD4ECg1BIW3fCe/I+sY
 HzzYtSV4G6tab6BqQWRt20XL+485wyga/eTr0gJoCe1f4c0jx2i9++nSvzVICstIZKfK
 bJ9XnSfxIy0jKjznnmJmP0eGW/sX7dajf+QZOW5kePB7ADRI8uCVjF/dmZEySoUP7aNP
 Je8SvMLBLjt4E9/tSPd+Cv9rAjvlKzfjKXNTRZnmF8LdM23KctetPJKgsOP77UvN3I1Y
 zO1A==
X-Forwarded-Encrypted: i=1;
 AL+hErGwQJO6PwLN1JutQejSCk9n1I6LntUujOIuj964YWf6MQTVT4ibeYHmytSCjzoIaSIYoAdJ8MoB/2ES@nongnu.org
X-Gm-Message-State: AB4q+uFw7bxThbdmsq6ocXuANSxsjzx9QZuav+xjVDABstzS7m3mUr3Y
 QkFdtyuufmpMBs/fnAQ14XjIdOvmpymJr91nOEo6rt3LwFVwMreJsQXT
X-Gm-Gg: AZFdTZc+E1kvkqyZg7ThE739uj4EfMbPWYRCoqfk+k9y9d1VvWyW0eoCWQKY7IgpM/G
 3LwvI5jsXr2ecmibKdxiIvBQSrr0lXXZ6qXa8OUp1y5JtNBqVWC72hDRB/WFD8XAqsQqvW9zWib
 E23GkNNo2/NAmLjp8R0pc7soRwAJ6WshNJWfIsGr5yeuKuaGgef7o20lzBkVo29x/+UtAAd3Hj8
 byEd+Axrg1kE0GSFv0imF3Cp864PhHkTFaVCOdPLZFE2MlBIIZD4F3k30ztcw79vweyPsFimC09
 qgATtzy/9y2yHgRTEpdNoi/rzhQaZ0LiAjUi3buidL4NoZdtnxFG7slPgvHBVJKukuR5spOMI67
 dFvCgrOAhkeW1GhW9UrmXW1EDdBrHZHtBkxLjQm0RcjWzPh0WmTqYxKNE9ifubIrC0VHUaqDH0I
 DoCGo+C27D12HI5D27bVGLSXH7QMB8DJGdwUAWSwJg8aI2Pku+1jM5BVVX4weWlig/F5DjQrnUs
 Dp3JXcDv99bHyogd17kb5wHsAAFxfaHP0bT0AQaahReIi0aYobvQ7qMOZatsVntn4uTTU0ii/Ae
 +IDCD5F2iYCzsB3HJ708CT/Dp0pC61SLuYIpd9WX2OpLKODC7jvCd7ZlwFUL4HCWYvKWMo+9Bxf
 DQ2niYfVgHd4HmAW+ud2qZeOj/o88HL2egd5ruuTZXRxs37TpoHC0FA9BG/p0gjaylV4MCdAx5q
 4iIcUEqMEShg==
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr1590419a91.24.1796782237588; 
 Tue, 08 Dec 2026 18:10:37 -0800 (PST)
Received: from donnager-debian.. ([101.185.117.142])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870b0e5a0sm1425618a91.17.2026.12.08.18.10.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:10:37 -0800 (PST)
From: Joel Stanley <joel@jms.id.au>
To: Chris Rauer <crauer@google.com>,
	Alano Song <alanosong@163.com>
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org,
 Corey Minyard <cminyard@mvista.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 0/2] hw/i2c/designware: Bus name and FIFO status fixes
Date: Wed,  9 Dec 2026 12:40:23 +1030
Message-ID: <20261209021026.11731-1-joel@jms.id.au>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=joel.stan@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This makes the naming of DW I2C buses usuable for the RISC-V TT Atlantis
machine, where currently all buses are named i2c-bus and cannot be
described on the command line (except for the last one to be added).

The second patch implements part of the status register indicating the
Rx FIFO state. Without this the u-boot driver can not receive data from
the bus.

Joel Stanley (2):
  hw/i2c/designware: Let qbus name i2c buses
  hw/i2c/designware: Implement Rx FIFO Not-Empty

 hw/i2c/designware_i2c.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.56.1


