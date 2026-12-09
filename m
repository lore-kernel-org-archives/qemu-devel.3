Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA24606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=HwDEuzf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=maO6se6qHLvLru8LdWtPDjJYXCxrKLMzOLv1IOtYwFU=; b=HwDEuzf7m24NdiDaCTWbC+
	kC4YEM2dGIssIeJ1TXMKJQdh+dyYn+MKV+gAaJTNizM+OJmEB9kFuVzHxxnd11QwziX+4cWe8SMgV
	2luDXVfyK/T6m2fKMah9vksc6k4jqDmD3m/aynxuJ5pkuqsc2YbQatMKNFLQjiJiSAZ3C6RQ4RTCa
	VvQ8HBMtUO7rH0YzqbRJkR/+LvDa0BTnpOhqUG+6TGk7Bq0YgWhOG+RdZNdXfZmVWjyvWsNZV160t
	xLYC1Gfxy2WOHKn8VjlLfUE3Hfzi6oUhl9ldzB+4uzjEadFN5KIQ6y8014DZyydtTeNbaQrJ+3/Wl
	ZM3XbyEK4Ddw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMI1-0003kC-3z; Wed, 09 Dec 2026 13:21:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHx-0003hE-F8
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:13 -0500
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHv-0003iZ-KO
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:13 -0500
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso8521815e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840470; x=1797445270;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=maO6se6qHLvLru8LdWtPDjJYXCxrKLMzOLv1IOtYwFU=;
 b=QsQ9C/qX5Nc7SZrJbbObWrttpdV/HandpVdYqM38sxmZ9gdzXHjH00XxMu7iG7gw7J
 8wfkMZJOuf8dnywAilmc8Jsm7irW49pg6HhhEWU1xSzvN3bow2eXJm8xtF+iP3C5oFiG
 AGBb5jxNr4a/AYO9x9DNUnzk01F9WrjpQXeNbIEpkFd1gnLF306SmlzMOQMbHoqGG5eP
 q2wexRKWZu9qcKlyb2TjLdcCtihUFiPKsYdeaIykT4JNL4+8BITedrYK4+AcWFbPvew2
 udsDCWh6zKYOZioY/71yFrZ7PtpCy8gMv3dTrkrCjX37ih0tYw6zJvLLUHpIwxNQsnHP
 o3ww==
X-Forwarded-Encrypted: i=1;
 AL+hErHJgzR0C21F7unpt8+lOnVm8xaQoC4UgUUU1CxpGpwbtNoLp+pvuMDlSAVudAeCYL/CEUA1jiaw5nz1@nongnu.org
X-Gm-Message-State: APuU4Z+/Z6ihmUfA6vrVPIva6gf2Oh2EaHDQRE5PaTMjF6UbEw15xIFV
 OfvrhzJ3F4jHB5YetgoxUhT2gzD5P+oRuP+sih+TFrCvq3aHO23Wuw6H
X-Gm-Gg: AZFdTZfM3FQG6QCLMbzZXVFbvRj0XR0wE73FR7sBNL5qBdZpy32CvlmYA1zYNDfvJHR
 RTPv2p4c7oOWzklleObT4EcCZs80eONbk1sHV+KRaTJRVqTTKjDfvFP2JO1xIjIczyTDsCIoJ3R
 4EBgJH3YFSB3wIYveOigvza+smZgBftGuCsrsH2n8Pmb5A2I5cKiqgWnxu9B40lDaRN0a3WKVtS
 UlNXuCd6ODaMSyV52qDQnu5uQgNF3aeKT6Eor57dJ/J7G789Y78MZ7/Kn0cuwEnUExt2BoTLnFh
 BnUohPPqjKFEVypSwI6PpI9wr+8nGr/4HMSSpbCRA25+o1Kfu/bSJSuP5iyglYIuR2lpZNyRayH
 UL8MF48dPdlNGxLEavVODCjcsFUz9+RqEnQaDZWouUkJBmB54Gi5Fy0t2HHgW8yOStiMY3Vpfs/
 4xsFSNVTMmHE3oo5L26eVy5M0jYZFmW3M4Oupipzlv41PICE0a2fLdVS0+gKJvgdXDuelikmzxB
 uTfWsbVLLEZsBsotavH3+vf8li/PD0gqJvKWZprzCPaEcLKXeKHbWpMaT3M1EnQRJG2Zz5OyWU1
 9nFAoBPCvZ/uCc1m3D9vXaSf4ovGS+mRTU8eggL2W6cVdo3Nz/y909PY9KY6VLc=
X-Received: by 2002:a05:600c:e556:20b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bc0ed14aa5mr46782415e9.8.1796840469982; 
 Wed, 09 Dec 2026 10:21:09 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f233bc1sm64061015e9.3.2026.12.09.10.21.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:09 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 11/27] hw/gpio/pca9552.c: split pca954x_initfn() into gpio
 and led implementations
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534684000.40792.21@free.fr>
In-Reply-To: <20261208170322.2021845-12-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-12-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.50; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f50.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:08 +0000, Mark Cave-Ayland wrote:
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

nit: the function being split is pca955x_initfn(), not pca954x_initfn().

Emmanuel.

