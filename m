Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7110B606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPyjgJvP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JR1HDvYb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdqp5-00024C-Pb; Wed, 16 Dec 2026 10:21:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdqoc-00023X-Dc
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:21:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdqoa-0006UI-KM
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:21:14 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbEs33506326
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yqqV0A/tR1ry+7tZIo+/t5uUwqfRhtsrzCr+WiXJM9I=; b=oPyjgJvPeNesj6Ij
 5/Q/YBLpHVJH1EhTreowEZl5dfvpTKT7NT152mgXfLkeDlhdjMLBzOj1rBwSd//H
 VHDzb7B6pDsTx3RnzfHc+SRmh2OtyXZVx5zHlwl2YubIwM8R08YBq44O5bqRspDO
 lTlRifs4WS7nY7w+Izr6VaiF2GKASYTYilJe+W3I+7xDwMjbkM/9b3xJEkRXAKGW
 YQAZpp2+keqV7U34a+hEFQFUy62m4b1vLUl02yaMykEiXLSFCCvZIwRl61oI6uU9
 zX8yjOJUIlP2E978fSvN8VLkuUasOf+1pf8+5ahqIWS8PLIoiPFsGVTJFwlCRctH
 OSTD+A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7ukrn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:21:10 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dbb4655b2eso390561137.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797434470; x=1798039270; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yqqV0A/tR1ry+7tZIo+/t5uUwqfRhtsrzCr+WiXJM9I=;
 b=JR1HDvYbzxXqoZch3zvr9AUKJcgW6qqJcWJAMBgXxe9pyvWo+yCeqgrnLj3cO5t7Vt
 RHkeqYQmsRk4h9ga0zW6ERRbczZ4Zr7oP2MRYesDGWa0bNKX0hQv1nOuoR6TRLMoJBDu
 gdQ71UZc+f2yNl9qms5gHu+ftRG2ZAE+64UxJgYydlUk1gSglo1J8w4IrFyhgO4gO2rO
 4nV7js2R7VHI4cj7vaLKfiEHjRHjRBsYvOBzcP9avCxdUPMo6VrycmZfCqUsGzz9lUoL
 5a3w8nvdJyywor/l0mn0uL79eqFjFqpAQIGRO42hNkQzDuvXZIEyB/vm59iDV0sXJ3mx
 hY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434470; x=1798039270;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yqqV0A/tR1ry+7tZIo+/t5uUwqfRhtsrzCr+WiXJM9I=;
 b=ilNoIViU4HUriQo5E/qeAhox+ltjvjS9jsvodCFHjc2aeCR40knwYaje5o1ETb6Vgx
 8FVtw69R7iUJneEtyLOyDpssCB4yn597bGYVe0/5mft7z+PpE5CsoLLltajtxfHQbr8x
 Jzl30Fgdt2rHag8hcwCi/vYbZDGAKk4R9sQFI/1Ari4feVuLCL30WOOtmPZu8bIEGbJH
 MJd10a8KdLqOPm7cG8idRn3fkXeb9V/gVcODpE+IUNLgOZ1LN7oDn21F8zvjsu6EZG68
 F5+SQxoXGX1gxnarRieWoCCGNTS+sABJI7Ay2Rah4Nu6VJmEkwzpvt02N4hIDLQeJuwd
 i7/g==
X-Forwarded-Encrypted: i=1;
 AL+hErG4VFz+IR+QOmU5KREX9k1FC7j7hW4DKaL5UdxNRTP9r6IOkltMMSpOJ048pP69iks7dj1x3Ubx68jm@nongnu.org
X-Gm-Message-State: AB4q+uHf+KbUI8XaeZdayxk1H5fyNqCp0IPDWErsgBcNfiik7gUPM3pK
 PDgxITPzmj8yDMAwoDpfGI2Tc9ZUqnAoaZTcMqvxN9ZrsTTCXaYVS8tohYLpjg5LgXcSpZO/lE+
 f6TcpUIKnLP51n8EiU/nPpmH0e28hoACIpcl+ov3+46uw3QB1KBWRvuq6oQ==
X-Gm-Gg: AZFdTZegmk+Znp6b0P2A+P4mX4TuyID+o77O8/LdLh5/f/0aXIEiDGMyBpEw7Gux1df
 +sSyXwtnUiXLtU8EFH38XbxQdt1j+/w97JboqNAi1kgXga4wcKifTslX6u/OtgshKoy8hrpD5eh
 GZusqiPAaemw3CxaoMkNjkH7T4eV1CzrUw15lPO5zLSFe0XyOnO0TEopxs12Wiw5dfDqGG8PlSl
 gF7nZSO1yWK8CIzAKT8ktAerJ51gavOYvgUYdmJ1LQVz35deLkczR9808gfp5IUZTK2b3zcSJ9F
 3kyD8Jn6dOkU59p/kr5xL/UfFKoz6WmV92s4+Hu3bPuHa4MAx3KpgC+6f6qLrgQksiL4Xr1FKwp
 rDe1sfNcpL0MIQyokPxcJWsaSJ1uoXCGR75WmZYSFW9OPZyFk3RxDt031GX8FgBfMxeP6aMIS4A
 O3CCojEjl1oYve7pNtAw==
X-Received: by 2002:a05:6102:8098:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7dbd2573812mr828973137.31.1797434469754; 
 Wed, 16 Dec 2026 07:21:09 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7dbd2573812mr828956137.31.1797434469236; 
 Wed, 16 Dec 2026 07:21:09 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm6127556f8f.28.2026.12.16.07.21.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:21:08 -0800 (PST)
Message-ID: <f042aca8-4421-4996-b381-e2e8c3539d4f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:21:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/15] hw/dma/i8257: use own AddressSpace for DMA
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com>
 <6e768cc8-5374-47af-942f-0a1987b23e68@oss.qualcomm.com>
In-Reply-To: <6e768cc8-5374-47af-942f-0a1987b23e68@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXwfgjfuwUYU/k
 9UhR6nX73sFS1w/9kCE5c1lsuhmI1ea5cSt8zLzdsfKj6t1w5JL64RQ7WLQI9NAl3KqiQa52GWa
 ySlGXhRw8j31PQTW/129P9zwLidZL9u+jCY3NICqBBsWs/4ISnVQLZeOPEisKV+Jy3PUfl6Bb09
 wKEBgIAX7ncF5MrfvfXJIWd0SYAEw/C08lm35NXU1+vPaJn+pahym5Z1Z0m2A82sVRx3b70cL1d
 FltKLQEibLijzmiglv5nc+eOma/sVi1Ca2r3s79jlXXJWnRaI/f1+ntcejZyY9BvRqItYRNcZqi
 lB9X8mtf45JKAgubXunU+d1TJXtH+xsqZR8cC+snf74knGJooc30e5J+zEQDLDXAkolY6F49N98
 BcacC69gOrLkV2/RhxBRiYX66Yl1veCdxF+UJCxZ6i/4LA7Kr7wprulWMwRAuSw2MZ7TEpc/Y4/
 4CTSkoqZPvQh5pQSCBQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22ac66 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fMnOV39zhQb9qIPuLsIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX63TPwJqiozp3
 Iic8C6eNe/m5Q31nu+akGSJeCZLEQwHIXMLAbB+or5i8soIALaNBtyfoVS1oDOJVI7ETGjxzFn9
 1JrC7An67+q4wSk8DlBIhi2fNUjuZK8=
X-Proofpoint-ORIG-GUID: FIQ9IBpO4JMCAggERaGz2H2qPg6wDt-0
X-Proofpoint-GUID: FIQ9IBpO4JMCAggERaGz2H2qPg6wDt-0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

On 16/12/26 15:34, Philippe Mathieu-DaudÃ© wrote:
> On 8/12/26 23:57, Pierrick Bouvier wrote:
>> Replace global address_space_memory with a private address space,
>> created from system memory.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   hw/dma/i8257.c         | 23 ++++++++++++++++++-----
>>   include/hw/dma/i8257.h |  1 +
>>   2 files changed, 19 insertions(+), 5 deletions(-)
> 
> 
>> @@ -435,7 +435,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int 
>> nchan, void *buf, int pos,
>>           int i;
>>           uint8_t *p = buf;
>> -        physical_memory_read(addr - pos - len, buf, len);
>> +        address_space_read(&d->dma_as, addr - pos - len, 
>> MEMTXATTRS_UNSPECIFIED,
>> +                           buf, len);
>>           /* What about 16bit transfers? */
>>           for (i = 0; i < len >> 1; i++) {
>>               uint8_t b = p[len - i - 1];
>> @@ -443,7 +444,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int 
>> nchan, void *buf, int pos,
>>           }
>>       }
>>       else
>> -        physical_memory_read(addr + pos, buf, len);
>> +        address_space_read(&d->dma_as, addr + pos, 
>> MEMTXATTRS_UNSPECIFIED, buf,
>> +                           len);
>>       return len;
>>   }
>> @@ -463,7 +465,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int 
>> nchan, void *buf, int pos,
>>           int i;
>>           uint8_t *p = buf;
>> -        physical_memory_write(addr - pos - len, buf, len);
>> +        address_space_write(&s->dma_as, addr - pos - len,
>> +                            MEMTXATTRS_UNSPECIFIED, buf, len);
>>           /* What about 16bit transfers? */
>>           for (i = 0; i < len; i++) {
>>               uint8_t b = p[len - i - 1];
> 
> Ouch... The decrement path seems completly broken. Both RD/WR. For age.
> Pre-existing.

The fix isn't that difficult. BTW IIUC we model a 8237A, not a 8257 :)
I'll include this patch when posting.

> 
>> @@ -471,7 +474,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int 
>> nchan, void *buf, int pos,
>>           }
>>       }
>>       else
>> -        physical_memory_write(addr + pos, buf, len);
>> +        address_space_write(&s->dma_as, addr + pos, 
>> MEMTXATTRS_UNSPECIFIED, buf,
>> +                            len);
>>       return len;
>>   }
> 
> 


