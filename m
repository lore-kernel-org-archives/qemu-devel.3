Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E79E606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mX96JWCc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsgy-0004b7-4G; Wed, 02 Dec 2026 17:20:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsgx-0004aw-1Y
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:20:47 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsgv-00024h-8j
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:20:46 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so5012493a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796250043; x=1796854843; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kj4aIDDVVDZ1tjy/g7/bLH7aS3i055/mzxN1kfb33zA=;
 b=mX96JWCcWPQ+bBmcuxkLGy7YFOzlqZFCPyhpsXL/aOH2TUJBEB6nZ8Iv+Y4BVUGhEn
 QdmWWAblEVGkU8P9/Gggd3rbLfBWeD1mdvKDkhz9Tm1r2zvOLKpFp4saRXxA3m1Zb8xg
 15X363Ey00HQdvLepAsnRQSQTbfhH1ibwZTo6fWtfHULLDm5ey0EqRr7dkJlhpPjk8c5
 pRr2EYBiUFtZBLwi/XLt2XXdEynoYR17UIjlqCvsoCPLv32Uu+dB5l+6bilq3QDOyhsY
 oZLrcywC+GkN2nXK9/6Yok+QfoGi+ObyQXpByajLHfPOObXB5d4QmHkCsabu976meHdg
 fjYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250043; x=1796854843;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kj4aIDDVVDZ1tjy/g7/bLH7aS3i055/mzxN1kfb33zA=;
 b=gN1/sXPTCQCSiSJEo/N5ltMgN1uEJNsyK41ODENqr2xnxWRAI7f241ogMvXnMeaSDW
 M3Cv6duJPg6Mw7aWG9hrVYQy+SAVoRGQ+rOisiLmFmSyC8wCDTfmyAQHHEhpKWP6PtkV
 RGF/7xR57k4d8YaI7xhXotI9HnfhM8cm4TdfoImk8CZMTZnJ2dYakIA53CtVtKRyP+PR
 2uL3thpXI/YPDjhNMdBIOUeZ+0nG2puJ40pX/7ZPOOZAJeUB0MLmMsjFhhzcPBhZq6dk
 QwVrDWH1ppA9IbUMwBKze7Ochj2P78iBtv16L+m98LJyMv4DIM2nHzJjHKWAEqJ+6snS
 lvXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFN1X4pEhyzk/e5TWF8HZOvIRHb4E4uAMXyeJ1py6kKZO0SN3admhfbLLy/AyJHx1ITU2E1kTGeJPy2@nongnu.org
X-Gm-Message-State: APuU4Z8YoH9ViV9SLPEXawD2L3yJdvkLkrj1Xr+EQ59iU4+t5xBLuFCq
 OrN8MSBiEs7uLsUIHXOcJ2FA6Vkz6OMwZnP3uYGkrtzEPIzZh34AdUGUwX7wuUE9/sY=
X-Gm-Gg: AZFdTZen9MahfsGzihjRYZJbDJfcGMe0+8eJLYEBsSc9QSJwqyC9nnYC0u55zJZr+SJ
 rnXX6WM4BgvQpvCFgn59kq17Z/ukeUY+3ru9KbXU2ZOg+zXNkwo2Zi9VgcEJxFzShrCOB558KNI
 DNJVmLeKgZ740nsknmaO7QW/bWNZuiNyMHMWs7pRF1oQ46A2Jlku7/SeXcDkHfYlKi2Pm9y0Nc4
 Ln9AMeuB6xBVz1nBt7ovr2inWrKoL8ZRkaqfv2hfEJWBfZ1AvYLD+qeCfhtDFRmfkItRmmqA5xK
 OMsnAXunWYqlBqCWdafEMzQsBBpwS/jFoCX1YueaB/2QdLIWp5GMYbdbiBy5WNE9FJY4dJlm/3G
 GV6kaE5FJ9dP0jUkyyOhdlAsxrGxnf2OgZBANuX+v0HZi5iJdz7k0zfKtsYwV5W+hXGaNtCC8j1
 +DM+8X1R6HJxTKMLPXiFMCZJO1KgjCh47M6kPfuo3uCs0RcaaAsNJd73fWbcdQtyu25ksAOPIpn
 G9aXZ4uIRitsJ5jjDhevUoFqN+50axkGdbp7qNPrf/LPZlVYyqdeddKDNOxlfGxCp53+nXVeKzO
 SIz/0zlpnTQ/YTZbgOKp4oC+OiewLkOs/meULd/vXncoeP3aGvmtNEH9QKmvqEFUmC2I7Q==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id
 98e67ed59e1d1-3b41c989fecmr37817771a91.49.1796250043109; 
 Wed, 02 Dec 2026 14:20:43 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7878249sm1060107a91.11.2026.12.02.14.20.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:20:42 -0800 (PST)
Message-ID: <470a8ac2-3b40-4d40-aa61-51734ba56b5a@linaro.org>
Date: Wed, 2 Dec 2026 14:20:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
From: Richard Henderson <richard.henderson@linaro.org>
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 alex.bennee@linaro.org
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
 <20261202135444.34994-1-ralerrdirsardx@gmail.com>
 <748789ed-bd3b-493c-bed0-fcc97c4e872c@linaro.org>
Content-Language: en-US
In-Reply-To: <748789ed-bd3b-493c-bed0-fcc97c4e872c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:18, Richard Henderson wrote:
> On 12/2/26 05:54, Artemii Mashanov wrote:
>> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,

Finally, please quit sending new patches as replies to old patches.
This breaks tooling that uses lore.kernel.org.


r~

