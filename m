Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5CD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Me/GV1og
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeAtz-00072H-7q; Thu, 17 Dec 2026 07:48:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeAtx-000721-DX
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:48:05 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeAtv-00054Y-Sd
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:48:05 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38692f62b22so1306058eec.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 04:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797511682; x=1798116482; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9IJrtWIaZuxjrN9RnCfVgkkG0gIioYqvDVFtFYdYmjg=;
 b=Me/GV1ogQBJhn9KckP7NcoEidQ6cm+SY0GdVEqas6kcvauk7WroGaVPKRtNZHIW2Un
 ZcI9xpr46wQ8gPFWwaZ8ece93BxDxa1Z0GHPY+eYBcxChOT8Gh1W2HCSSHw2CU/aDtm1
 FeEvDGpnHqtUDwW81b9w1yc3D0aaYb4Q+XlIPXzHcUp4Il5kRi1qioISpohc5sdqsZw8
 BMWAkUNH10hJ+Q7S0hqKDxyrbfSLTdQCbwp1tF1Mrc+RUujFBAZLZdwRxh9aMfvhCjfd
 3SKwZ35FOMeONrHGATcj3GyYwqVrqVwq1hneB2woPHWma4/HL7EHIJXYvOyo0tsUZubr
 zn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511682; x=1798116482;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9IJrtWIaZuxjrN9RnCfVgkkG0gIioYqvDVFtFYdYmjg=;
 b=jFPceQrPFtoLR7En0U1xJwaP7u8Pu9oW546ZFtfX7+7hzBQEB8Kf0CxOpLqNWHbmBX
 bk2mDAChyTlgavb2yRCVgAuFtpLb10kvfBo+O7gJsPB03ZJngYZVKHDgjtMWMby0A9M0
 8ptbrnOfxbs/NZkAPvhJ7QdPMbM1wXTQDJ+EVUqv99Utk4RwSXgqOaboJBgvFNd/ZKJS
 fg2osNvlv/va0G9QmG5esjgWGvSKP/IRLyZ7x4EpdgPshUY2I6R+1y1Oop68AymCuSeI
 bLMIX+hTgQFmBpTlsUQPGD14FO8d69oHUXshWaZW0v4KBZRjBDgd202xg3qATwEYHA+6
 sZ6Q==
X-Gm-Message-State: AB4q+uEGrYRQ8Lh2H6cebc7sznMTOi9fOVXcdXVKDiB8zVWlwiZcDCYe
 cXA+UAljfP2vGBCSo+ujJe3O/rb8ijREoweE89FblkgePc5bMmtNFmvpaPPMzcDS
X-Gm-Gg: AZFdTZfXGubBSm8JBP47ud2Dq2ey5SIH2fou505zdu7YfFpsgaH5cM7znHlDJ7Ik/bh
 O3EyYAViZ2N+5quVE/gW1kKzyDbYl/E35GN3rbJdrSz/DLVQeRbl9+Ymtye2T6QfXKbln+FQM+4
 h65MO8qhKODUw0za9zhvURASnZmvZpvgifeL70Iz4Y/+BK0LTeJbCNwMuYvFeIntBWxx6ob3C1W
 4bjtEH3AnnQoFbmonwoY3cs7n53+JTlq3G6qMm9HJ8j/rjrJeiFDqG2j3kiUTvz0qJfcb7tCQVd
 J+kApDrETnG8/7r/6OL4VSlswJfa5TkO6gg9txkycJfc+HtvS54FctrUQ5QZzMPC/5SSmF/1niM
 giPdEPne5J7txQUSy167DVk7yUYIVhNV1OKLrXJrah4WkPprUmqdSbMYgTrklOuhq+RL20F5jP/
 MVTDXEASa960Fpn9+AlOow7v1EbZSOQwFWZZEB17NsQNUwlOHp1v1lXoKh0R09vKVT45AzVNBwQ
 f9Z6mAb+DMoFaAwgFvINPCvnA3xjfUdIGIlf0SSECfzwGa13/WJUYXxNy3BIrOzp1nYDPO69VTd
 x66jITggpWy8BpIQpPdZtLSkXOS0SSwj9VDKgtZrdYiGj/sxZZS1WnSQK7n6Lwl3Qqvjmi9B2Gl
 bTfl1dw==
X-Received: by 2002:a05:7300:f690:b0:38a:5951:97b7 with SMTP id
 5a478bee46e88-38a721e81afmr2002819eec.2.1797511681639; 
 Thu, 17 Dec 2026 04:48:01 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7929sm19506583eec.11.2026.12.17.04.47.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:48:00 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, linux-cxl@vger.kernel.org, junjie.cao@linux.dev,
 anisa.su@samsung.com
Subject: 
Date: Thu, 17 Dec 2026 21:47:57 +0900
Message-Id: <20261217124757.3023-1-lovemirae94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201115128.597068-1-lovemirae94@gmail.com>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=lovemirae94@gmail.com; helo=mail-dy1-x1333.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset

Ping. This still applies cleanly to current master.

https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/


