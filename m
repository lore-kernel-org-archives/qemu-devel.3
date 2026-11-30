Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F532606A331
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+z64FCo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY07g-000645-02; Mon, 30 Nov 2026 07:04:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xadimgnik@gmail.com>)
 id 1xY07X-0005zL-5F
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:04:36 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xadimgnik@gmail.com>)
 id 1xY07V-0000ei-BI
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:04:34 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6311960f8f.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 04:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796040270; x=1796645070; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
 b=A+z64FCo/yiy7djY9O/sXyUroRhCxyipX6xqrllS0LJ2TCRnDxd1IceMEtnyArTCu5
 wAHusHTIyk4YtCmLRfF9Mwodno4WkaV66nkXzYOFtU0bEKbnkWNDQetzglzQIec7bjH0
 XdhebTcn9jYpMlAI+bdZyIN2Np7n7lkcYxxiVDGj+fJ4M3ZaLFgTJpNLerGfU/pnENO0
 xa6BGxXhxNz3yBoK3ZgRt81v1hEw4nTpc3wmaHaVhyTWerVBqtFRVT5oLarhw0TfQ/x5
 4+tBirsSYRWpeAoBhaq4tNGkW8QmP5k9//IuB6IDpldlnxJ9+K0liYRhbnYWWShcmNta
 G8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040270; x=1796645070;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
 b=lYxXmtWvivUregN0T+DazSqT9XA5hJWcf3c31GLChA48DPk1hu0ab2H1/+sAHfuV/L
 t46F2vvtJJFhLktg03dAvGPsudGqJzVf1ACZgAsueaxMVkEVYqoun0GxQMeP3WFSoKyB
 8sU/iMKC5vkfvYomd1k+aB1K+j4wCzzvpopKwJZ72JqGcTl3kbaqNCAP8tAXPqClszWo
 AvmzsxMsY+TJEG0SR+Nvihtp4oUwVOqLz5lowZVPFVAiO1e0h5wIRiD7oXmQ2TxBafnv
 YtApgNvioY0Qybjn+doc5qRe/ZCpfHrTw/+gBsB2cFlJuJHuAGfuVIxPgpAAi6j/3PG5
 BpoA==
X-Forwarded-Encrypted: i=1;
 AL+hErEPinnyJTTj5i1RO6BTs6sIp7XYCtqsI6LyKUeAdollXkQo72bBJI+FWxAKYHSJqUcjdJK+TS3oh2r0@nongnu.org
X-Gm-Message-State: APuU4Z/Gjwf9Lttuf1X74l8+w/htv0REQ6MpyeHLXwJp/C32ytXVyPPT
 sN/OybEijYtSKgYrYR4Iw4JZ54zyIOdIgBEwDrp93llHA5pXFNpWTtVc
X-Gm-Gg: AZFdTZdDcKwBPmsOYoSGbCUOiFVBY+YCwCiWapjt3vwOG6fiJdq2zGpMWFouanSFI4B
 4vcv1grgYTTD4jIn1byjSE4K/oVYFl4nnRkVecLRxGxCo2dWMBW/Cf7+f0MMgjH9hTyKuPqX5wd
 JXZa7RRz2sSV259yN57FJfIlhi/7GnZsmFzynXgExrdwdcuFK0d9qkMKkkg5gwoTvrXziRU7CFZ
 k4VtY2dBlPhn/mXt881M5nBHr+lttPp95DSMIrZLnh5CvEagWuCho3sLsI5kOarE/Tt8NJGUhMK
 RWeEEE0ZFUaURqZFlRbqsDIZYE7T/6K5NW6gLxm/Hb5FWFKImghJewy808jlf+C4psXOruTIclr
 R0t8P7S3QUHWcN3i2swbE0UdI7JADYoy3sRYj1m8ZiltOA45L5Wuq/I1TmWjUiHqoXcNcmsVPtR
 t93xVmGCsxBNXr4o1tqvGT9C/svopVWjS0YYSMGfwPKJLJj3hCdHZdtbCEs0hn2mnTbjzIvYa21
 tBh8ECiDgfHY7kdwqniT4ixS5omdaEk/crROYe9/1ToGqsYDXfKe+rdB7887naop9c407TCsuox
 ME6PiDKggrcxcUlqObypCIoHcqvHx1GvvsWDrSDMzGmmkPJvlEcgbWIOfpCz5tfq5kAFryZnYey
 QH4uXi/aJZpL7
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id
 5b1f17b1804b1-4bb88786ddemr612526455e9.0.1796040269444; 
 Mon, 30 Nov 2026 04:04:29 -0800 (PST)
Received: from ?IPV6:2a00:23c7:df82:3001:8e3:52db:f145:4055?
 ([2a00:23c7:df82:3001:8e3:52db:f145:4055])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1032693985e9.3.2026.11.30.04.04.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 04:04:28 -0800 (PST)
From: Paul Durrant <xadimgnik@gmail.com>
X-Google-Original-From: Paul Durrant <paul@xen.org>
Message-ID: <2cb0d0c8-602e-4c4a-bf12-ca61797b34e4@xen.org>
Date: Mon, 30 Nov 2026 12:04:27 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/21] hw/i386/kvm/xen_evtchn: Fix off-by-one in
 do_remove_pci_vector()
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant
 <xadimgnik@gmail.com>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, Hui Peng <benquike@gmail.com>,
 Mark Syms <mark.syms@citrix.com>, Feifan Qian <bea1e@proton.me>
References: <20261124232247.23169-1-dwmw2@infradead.org>
 <20261124232247.23169-9-dwmw2@infradead.org>
 <8e8fa5ae-f30a-4e38-8aa8-cd46e3b4ca31@xen.org>
 <51d6301de00d83468af889fd4eda0e9cadf23ec4.camel@infradead.org>
 <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Language: en-US
In-Reply-To: <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=xadimgnik@gmail.com; helo=mail-wr1-x42e.google.com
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 13:31, Paul Durrant wrote:
> On 25/11/2026 05:03, David Woodhouse wrote:
>> On Wed, 2026-11-25 at 11:16 +0000, Paul Durrant wrote:
>>>
>>> I guess I'm missing a subtlety here, but the test only fires if pirq is
>>> a multiple of 64... so why is advancing to the next word by adding 64
>>> not correct?
>>
>> You're missing the same subtlety that I missed when I wrote it in the
>> first place: the loop *itself* does pirq++ every time, so when we do
>> 'pirq += 64; continue;' we end up adding *65*.
>>
>>      for (pirq = 0; pirq < s->nr_pirqs; pirq++) {
>>          /*
>>           * We could be cleverer here, but it isn't really a fast 
>> path, and
>>           * this trivial optimisation is enough to let us skip the big 
>> gap
>>           * in the middle a bit quicker (in terms of both loop 
>> iterations,
>>           * and cache lines).
>>           */
>>          if (!(pirq & 63) && !(pirq_inuse_word(s, pirq))) {
>>              pirq += 63;
>>              continue;
>>          }
> 
Given that (in off-thread discussion) this seems to be the least-worst 
way to fix this...

Reviewed-by: Paul Durrant <paul@xen.org>

