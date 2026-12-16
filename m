Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C581A606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSA7OQnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSx8robB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdu7s-0000j6-Rt; Wed, 16 Dec 2026 13:53:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdu7q-0000ij-5a
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:53:18 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdu7m-0007Vh-AE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:53:17 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFp7Hl3946946
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 e4zJT0CtOHtIcXjx8I5NTDz1a/xNimUU9Nf9MCUdm/U=; b=HSA7OQnPGwiGJV19
 KdDC3pqwdebr5dkb3GGzoGM3AviAdBTtZ5dnyN+hStjwNhjjyMqBg41ahZ0F1Gu8
 NT55sVdbUhAmwRiJmYEoK5cip9bgD8P+tLSmNkpTsG0InBwKKWH8lXvwUJrZgeqY
 BYmG7uQbpi4D1K4wW8QOi97cXg9WlXZbr3CzrjXiNmNoRnFCjJaMUnOzhEuYgx4l
 o15A+AL3mESDKmfwUq9oy88RoZuKBK5YDFzr9sKnVkmYxPdKLskaT+wsO01ZWLx3
 G7t+5QhXL03oI0EBAr5Cs6UnzK9GzczoWqMjpuH16Jtqb23cCshy7CLqqD4hdcdv
 qxaF9w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aapdm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:53:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33713e5e6daso3120099eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447191; x=1798051991; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e4zJT0CtOHtIcXjx8I5NTDz1a/xNimUU9Nf9MCUdm/U=;
 b=JSx8robBJ+VQhA9pExdXoj88xt1YOnqflMnRX4Avv+1GjI2mQ30wPKH4PTQGDip3Rv
 sapHTCTRVpvCIOXWn/cIgFzGBPeDXNOXgsYyhlUx5W90FqAJd9SyypqRy27v3QdQRxjF
 NpZN1Lxd4U6OPPNMsb7m3yhqByX5VJ8RPNqpbtFe5rBJNtfwZc0VRzRG0tT3yAX8auuY
 mlvsIhrhaO8Bo7cLBAneGVadQ+Ba02CpkyyJWKjnwhLJIMFS8xPabA3QcvFYv3koYF0D
 DnjtttALuVzyD4BXRW2fVRUXAjW/DZqo8WELjUXS9ZVjWCnddEUi6wKgeQwHVT5TtqF1
 GESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447191; x=1798051991;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e4zJT0CtOHtIcXjx8I5NTDz1a/xNimUU9Nf9MCUdm/U=;
 b=PxSJTFhwkOMtQ9bnVjFaZtYBHZhexumczE6DJHduKtVNpNNiawUVhPF5ubFl5+Cv6o
 DCATgOmudwrGTINJtbPAd1iOSUhipouH4i0KZTwL258otsg7WfBeUYY63irt7YAWvGBx
 9bwHnT2anMJFKIv2eQcyRqqqIkyuzis8Ulk5DGqQyrqu4OIJ6whpmjD5Cmb/nUBbcI6O
 rqvFjet1lV/Nb0wT2iNZfxqck+gebEubfSOLD5klADIxjsdeUsz7wcZ7E7dBKQiX+JiO
 2RzcpSREuq0SGzvTv26xyUSDrIafxByJsgW7XR4LKROaK/Cle+DM0Sz9F20nq8t7ktLb
 OJow==
X-Forwarded-Encrypted: i=1;
 AL+hErEPa/zC+3JW7kYA6/BKO2VTM6tyUBb8BoafjWcdSMrLoxlvbbUSqJOLrSXvbwASlzN7PStc5dLqy0wm@nongnu.org
X-Gm-Message-State: AB4q+uEafJ7EulfLkaK7VPbKewUysuzwD+hiqiU82xLFmbe0xYqtBvjB
 2tbuFg5CQgDhXJuW77rh7+WCYINrux7/cJ1N7FlGW4ezVN3f7l/F2MPz+HrymVcRsE4YWexhy9T
 K7mMndgL7mjdmMCDE2areGlB2akz7oARbqXjO/UDPsaijaPjYj9x4BL0ezg==
X-Gm-Gg: AZFdTZcrZz16Eg+Jyfg+Od3NqlNUBoPKXCYl4zdnDf1bg2T47hjvD9M7Gq9FojqzrTr
 cN4vHWW8e/pTnkoEIOvSZLZ8SJ1KEu+mRNQ1DtEoucSXeUoDZqiZqhjsaC1Emsx1vf5fPXp9ag6
 xgTQqCuKzfTGPXtOZp4Qn/p68NH45x6pO9i9Df8Hlr5F9leU/F6oZZbOswJO+3Y/KH3bVfxFj8m
 kv2OsjAidH7uKeOQR3BBut1HgIzr3OaPTJthpzEbzYTn+9ExRl8PXC/uZl5dukGqfkzOyX4rRx6
 Yla+f+RELU84i46T+SWN+5SXTTlXNUvVQwSULCBo+mwy/xKuHPAt7N9enZZaJ7/Xf7bh6RZAKO7
 8SPCaqgxZtT/PT7R4w3h8teJ1nicBKLyoxHgZeridvtpN6TAHJti/nftCQZrPGg2DxR3ZsB8kf5
 dEGIYHYcmXawfOy/JEG8GGZjx2uwhWvwoMj3CclYJmqoRka+KwnrjJNQ==
X-Received: by 2002:a05:7301:1f10:b0:386:a193:9afa with SMTP id
 5a478bee46e88-38a53f8efebmr5011741eec.11.1797447190843; 
 Wed, 16 Dec 2026 10:53:10 -0800 (PST)
X-Received: by 2002:a05:7301:1f10:b0:386:a193:9afa with SMTP id
 5a478bee46e88-38a53f8efebmr5011698eec.11.1797447190212; 
 Wed, 16 Dec 2026 10:53:10 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm13368130eec.20.2026.12.16.10.53.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:53:09 -0800 (PST)
Message-ID: <c9ea864a-66f3-4053-b5e7-5c0ea4ffba17@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:53:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] hw/dma/soc_dma: use own AddressSpace for DMA
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com>
 <fd51bfb3-d79a-4db6-b7c1-7afcfc1b47c4@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <fd51bfb3-d79a-4db6-b7c1-7afcfc1b47c4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22de17 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fMnOV39zhQb9qIPuLsIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: OhnVrmJHqstdufafdIKuRpTKRtIyUnoq
X-Proofpoint-GUID: OhnVrmJHqstdufafdIKuRpTKRtIyUnoq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX0+kMrkF/l6YI
 1h805WEtPjX0ZXm/uPv2SSSUQtlmpJgOTGkhB0bKbRK9hOnCWzo3pQOmSMgjCBM69SQS5ZUhlvd
 4oN+UWNu1U11Y7cpICpP8ckpxvlRvq4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX6weJcvAmknvI
 GWn/OeJWQDqnm83aVopX7Lu0PmpurOxbJtDlqGBoXc7l0OeW37TjPBsrYGuIpHDVQEcem8LPRni
 xCKqId4ZCG0Dq9dlPjSzJTQqcHvACGnUf829xs3269EUdI1cqRCebvfSGfqNDa+2I5jOhmMXajH
 YLjVvzgzwhQU2L2J6895axr7umU54BPLJriWdsBS2j3S9+nbgLk1lg0ovrVQcd2eW22iUFnXM6D
 cAakudGHBNh3CTKX9nSXMr9b724qfVNvU8d5sUXj1IMcNK/5aSTMQ7KnMGRQUt3mEoHs+A9vIA3
 uh48F0JQaeshxs1Abdmw41FU7zpKCOfgwySr25O8aq1hsQqWqc19e2qBUAbVvEtX3x/kOMqJ/Hc
 8I/DQex+5inKVo3GMMptyTvxF/jZyiM9aCmShI+va0SyDz1D63svHLd00SbZ8HPnIesfaNlFWRy
 dpoLqDaJB4xamvgIKAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 10:36 AM, Philippe Mathieu-Daudé wrote:
> On 2026-12-08 23:58, Pierrick Bouvier wrote:
>> Replace global address_space_memory with a private address space,
>> created from memory region passed in parameter, from omap_dma, which
>> originally comes from hw/arm/omap1.c.
>>
>> Since none of the devices involved are qdev (no realize/unrealize step),
>> we never free this address space since there is no deinit step
>> implemented.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   hw/dma/omap_dma.c        |  9 +++++----
>>   hw/dma/soc_dma.c         | 14 ++++++++------
>>   include/hw/dma/soc_dma.h |  4 +++-
>>   3 files changed, 16 insertions(+), 11 deletions(-)
>>
>> diff --git a/hw/dma/omap_dma.c b/hw/dma/omap_dma.c
>> index 16575e73b78..8d82b3085c5 100644
>> --- a/hw/dma/omap_dma.c
>> +++ b/hw/dma/omap_dma.c
>> @@ -23,7 +23,6 @@
>>   #include "hw/arm/omap.h"
>>   #include "hw/core/irq.h"
>>   #include "hw/dma/soc_dma.h"
>> -#include "system/physmem.h"
>>     struct omap_dma_channel_s {
>>       /* transfer data */
>> @@ -348,12 +347,14 @@ static void omap_dma_transfer_generic(struct
>> soc_dma_ch_s *dma)
>>           /* Transfer a single element */
>>           /* FIXME: check the endianness */
>>           if (!ch->constant_fill)
>> -            physical_memory_read(a->src, value, ch->data_type);
>> +            address_space_read(&dma->dma->as, a->src,
>> MEMTXATTRS_UNSPECIFIED,
>> +                               value, ch->data_type);
>>           else
>>               *(uint32_t *) value = ch->color;
>>             if (!ch->transparent_copy || *(uint32_t *) value != ch-
>> >color)
>> -            physical_memory_write(a->dest, value, ch->data_type);
>> +            address_space_write(&dma->dma->as, a->dest,
>> MEMTXATTRS_UNSPECIFIED,
>> +                                value, ch->data_type);
> 
> I'd expect checkpatch to cry for { }
>

It didn't say anything, I'll fix it though.

>>   /* TODO: take a functional-clock argument */
>> -struct soc_dma_s *soc_dma_init(int n)
>> +struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory)
>>   {
>>       int i;
>>       struct dma_s *s = g_malloc0(sizeof(*s) + n * sizeof(*s->ch));
>>         s->chnum = n;
>>       s->soc.ch = s->ch;
>> +    address_space_init(&s->soc.as, memory, "soc-dma");
> 
> Eh, not worse than what we have today. SX1 code base has so many
> technical debt...
> 
> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


