Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B9B606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGvHMQWT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc1YV-0005Eq-8e; Fri, 11 Dec 2026 09:25:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xc1YQ-0005Du-IL
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:24:58 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xc1YN-0001bW-4X
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:24:57 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f020d0169eso4901595ad.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796999093; x=1797603893; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J4gIf1MrQ9GRQKtmJs25YF28sXdQBS8dVjwAXeEWN3w=;
 b=UGvHMQWTWHb9X78ZkoJDEv73sqk+VceOHZ6Tdgny/C1/a7uHE1yM4fs5uSY2SXzxpz
 RmNfKo+7JCtSRwOs4Gsj8LSkI9pv5V6l7kpeqemipWaAUGY3yvCTf3VTlAsl7brxeyt+
 nOsDstedL6NRjYfOrJZMC0cNNCZxebqe+79SSR3+WP+CN8l+208HH+pZsepa4GhAIwJp
 j2NUKaSzven19m9oOeIV2Yus3R6WR8B56XrZF8IoqBH0yE/ooyaQffOYFpX6cCtmu7kl
 q9KTWBygdsM3p3wZxZ2k3Y0W+rZEkjY3p2MUl+5nnWQJnQkbgbvKpXbrhYVr/LAL6di6
 mwtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999093; x=1797603893;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J4gIf1MrQ9GRQKtmJs25YF28sXdQBS8dVjwAXeEWN3w=;
 b=WIbkONTM3hL5aTlI1ROSRIEyXmIz3qh5onk5RXfF6huKeF+GghxlztwbCZ4l96T4Xm
 CPnhYfyndi79k/qi/MwSTxLDtBscoRdVVydPqp2esiJeHkTgMd/EfvJl8xd37AiHbtrh
 NXJgzBg7sIWijif3OnGX7xiRFpVcq72Pvu1rcrrGZNXYkZNFsOiqsCIKHprr/WGsnWI7
 2PWbaIFbooACv95g0egWIcnA6njh5yUHqJakZE6E2982o1FQA14XRUqsEcP3mMh5phYU
 Fadj3zOFT8Bf0/cY605Y6Hu3KxL8HBXFAuTRnW37eVsI2ikJkSd0BLLCQBsNzVnM2bsl
 VgzA==
X-Gm-Message-State: AB4q+uFzb5dWWEk6NGXUmQjlwxALk8xJjTC/pXtijYornMqbRE3P+VVZ
 vIsfgtjL62KYGwks/yGL7tss2P/q9QB4V0zlvXXb5yyzUCzRKTQAFjPt
X-Gm-Gg: AZFdTZfzENJ/IXTu73GxvYIZFs3nvSKs79L1DkhnXgGHlNsZXSWWFmnsFUq8PJ7xeAf
 WK55xEdsEaYkgZWTrZ1HsmaUxdzDo0h889gPjGMNyftE2vhNcZ1UFx1kOkwwjaKWiOJtGWZs3lx
 3/qUyjyxKVr/SdiHjzOgOPwDoYXUb+tAnXf+uX0FyBBpxuDctV7a0KVTf50AYx8KkUSti7PY6D0
 dY3lIG2TSSTdEd6p2uHcLVPSTq6o35RyNjeH3uQLxjXldcRFpExpdiGBj42Y/ngdcrdxiEjHRbn
 Zy1MfKcOUJS+10bXeS9LVLAvG4P8aA2DL04B6yJOKN+mXePYQz3xF8//YPL5bvFL7xeFK4K/D4Y
 ri/fGe/hmDnS8QgIhFKr+LrGjfnvQchyhHmn3Yne6eHQVumu9KdYim48wfMz3I5zVdkpsHrllT2
 B8n3WAUUXffnfYLiAKEfGFvwBiVLM5Tm2RzwzjKTMD0lL0pblEqzNePstO8fGNEzzwqo/RawU/Q
 X2QoY2jP0jTU4YWJAaS+ecoRxOKrSmZcfEVqF4BZRTm+Z9ypckYXpDL+0Te2vUPi7g4IwRl5Aa0
 K6MJju4x9SewdhbAjSA27xPD8DE1Dl4=
X-Received: by 2002:a17:903:fac:b0:2f0:7707:2294 with SMTP id
 d9443c01a7336-2f47bb30158mr30051365ad.22.1796999093318; 
 Fri, 11 Dec 2026 06:24:53 -0800 (PST)
Received: from [192.168.0.111] ([14.19.80.33])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a2d89sm20122785ad.47.2026.12.11.06.24.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:24:52 -0800 (PST)
Message-ID: <2b960fdb-6517-4364-9729-7b74215d6d47@gmail.com>
Date: Fri, 11 Dec 2026 22:24:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add RVTSO memory ordering for vector
 memory accesses
To: Chao Liu <chao.liu@processmission.com>
Cc: qemu-devel@nongnu.org, Tao Tang <tangtao1634@phytium.com.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
References: <20261211034226.92784-1-chao.liu@processmission.com>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261211034226.92784-1-chao.liu@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x636.google.com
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 11:42, Chao Liu wrote:
> On Wed, 25 Nov 2026 16:11:05 +0800 WX Chen <wxchen0913@gmail.com> wrote:
>
>> The RISC-V Ztso extension provides default memory ordering of:
>>      R -> R,  R -> W,  W -> W,  without W -> R,
>> but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
>> currently lack the ordering listed above. This may not satisfy the guest
>> requirements on hosts with weak memory ordering.
>> This patch adds the above ordering in these functions.
> I noticed that we have some standalone patches fixing RISC-V TCG
> instruction issues. I suggest grouping them into a patch series and adding
> related TCG tests.
>
Yes that make sense. I'll send them as a patch series next time.

Thanks,
Chen

