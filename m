Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87709606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ffAJ+uJm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefbm-0001Hx-U8; Fri, 18 Dec 2026 16:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbh-0001Bq-J8
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:35:17 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbe-0007LW-99
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:35:16 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f01f296937so20961255ad.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797629711; x=1798234511; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=ffAJ+uJmkrhpl4G6bm5KQVn4of9J319qVlL4zRYOamMu5ueHHk1wCfwnDgzjWUENHv
 nLlQfEWOzKfxEjj1RohOoQmDCbkgH4YDAO15o6nm+HUsoZIbX88jKEY6cUY8lC6kENXc
 Wxu9cbeLcGAbGZA5SD68jA7WjiM5d0gPfA4rDx7986R8SdCqpYJ5tJhiG+ry68CHC78A
 VfF0Kcjlfl+Af9+kscPXCS7QzP/DXT7n+WL8M0SZuYFj67aiYx1iOSYZtXJq1iL9srBJ
 JHZsM/MovmcnzmGNv8IYdHNojo1F34H6mlxXc5FSEzplfiN4fiEqyXyZ/vT5/cp5hczO
 /ItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629711; x=1798234511;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=NhXa9g4Vyge0CWjkve+kqr7W/SiOTc/zgTiTYgabFHuO8qtym25Lx4fRO/5LszNUUt
 cQeiXOWTlWmWltglg3oGOVdL2JoCjl8c9Lr8UaVL2BIEn8l8AdDHOmrEcHjOV09e09CL
 /a0KXIqt6R68ypmyHxyn837NRCCBRSSDKFNh65w5s+kGUlVJ6GqgRNIVKj7SMxUc0ulD
 dL26R099+WIH7xow1fT25anDP0wbhuamMv/3MjRxTNMLzQ+YIdcUq83IjtZcI1yreOaG
 FTSYszMioz6339hS1T5tXBZZAiWI0IrJMRC5+HBzAX8bCpvLOlfKGs5c5iT7X7Wnw7xa
 enoQ==
X-Gm-Message-State: AB4q+uEaFPiwL+oXuAZFuNnpJwol+418f6pirsROWj8o9yw1zJ8aYgEC
 v4Zkyyu/MZkhoXOxf/XKHxlupez0ZiCyI6c3xJuerDc9hVK/sC5FqMuyn7tjpxOrZLk=
X-Gm-Gg: AZFdTZdJSe8kq8YmLID1Fg8dC+BC2+/2ebRXE4uSrva1SXBnOj43K47Dk4VbYGQppMJ
 bcDP+c48ytfXY15xRgpx6VAfRsvwuv65diVmIDr0Gv4BuPwoiq2oBBUyW8HBaaqZOOzfTiadta1
 Nq9hO1hlSLE7liOo2VRRVCBQIPIWzu7pXqbm+dbzAjsE2Sm69qxuMT61rrlKm6Md1kWV74zmaAA
 4Vgr0VXf49j/jK3xF12+vG30eFY5tvnn1LpQgpPszzD457Bzr9UPkyuOTJuvNtpQmJkXXWBim98
 0B+LIXB80SuO09TT1n5XvVd6TfKyTQhmfrJ6q/H7j5UdWKtCY0fJvjOSq01gssTdYrvdESIjAwn
 Z8o5z5s6j4zWSlVD1mHl7+tCP+EykuYBtodEZGQndNHWc+Fpnv+wn1NlVRxojQO+xoR5N9/NsiI
 2+mNgb2MHX2fWKmHw1plLTOhxdsbECgDwz6fUUNMxLZv1GCsaVnOc+ChwmuGHvhzlJqwl3wNKIS
 8jX1moTT6j6sbrjZkO/9DDSZne0pUYBX74uNCITNi70DVuhAtf1dd7pI7Xt44x92McMWrPONYx2
 Vjf1GHD1GSrwAy8w5Rah0P9ynokFtaB5SreeJffaxJ17V24ntGBUuepjOPBffUY4piZavtuivcs
 Fpbp3X6hTNf3mr6ZA9w==
X-Received: by 2002:a17:90b:4f8d:b0:3b0:9162:948e with SMTP id
 98e67ed59e1d1-3b98f685598mr2766005a91.27.1797629710871; 
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79be2f7dsm11999573b3a.29.2026.12.18.13.35.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Message-ID: <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org>
Date: Sat, 19 Dec 2026 08:34:58 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>, =?UTF-8?Q?Ole_Andr=C3=A9_Vadla_Ravn=C3=A5s?=
 <oleavr@frida.re>, Song Gao <17746591750@163.com>,
 Alistair Francis <alistair.francis@wdc.com>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
 <87cxqy9xg9.fsf@draig.linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <87cxqy9xg9.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 06:54, Alex Bennée wrote:
> Karl Mehltretter <kmehltretter@gmail.com> writes:
> 
>> On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
>>> + * Mark the scope of a helper which stores to guest memory, whether via
>>> + * cpu_st*, atomics, or through a host address from a probe for
>>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>>> + * locked against new translations until the guard goes out of scope,
>>> + * so a stale TB can't be generated before the stores have landed.
>>
>> The guard in this patch can deadlock QEMU because the page lock and
>> the BQL can be taken in opposite orders:
>>
>> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>>    guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>>    takes the BQL for the MMIO part.
>> - On a device: its I/O handler holds the BQL and does DMA into the
>>    same RAM page. tb_invalidate_phys_range() then waits for the page
>>    lock.
> 
> When it gets hard to handle these weird cases we can always use step
> atomic:

These weird cases do not require atomicity.  Atomicity is only ever 
architecturally guaranteed at the cacheline level, never across pages.

We could perform the stores to the RAM pages first, unlock the page 
locks, then perform the stores to MMIO with the BQL.  There is no race 
here because we never cache TBs that come from MMIO, nor consider them 
for clean/dirty.


r~

