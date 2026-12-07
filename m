Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A3B606A682
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QzoUhiZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HYkpdQ82
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagNc-00063k-ML; Mon, 07 Dec 2026 16:36:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNY-00063I-3N
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNV-00028q-Dz
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:11 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7L3c3M138767
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:36:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HR5VhGm/hOc33T7Pk4pcRbpLDNgfsaMkudU8M+ffvZk=; b=QzoUhiZa9Hmqn8Jw
 Kv+qd/HYk+YlDTtS5nvTtYDE6/R7WY0y4gnf3S2y8Kf2osXM+Lq2pthZTBbit53P
 PTf9XMPXBnh/OlIyt38BWecZYwmiF2oRMJIKyYpHegyQ44zVnlTYvoOHLswua2jG
 xqP/TE081CGvE8O85IIJYHh6mZGh/wYd+k53qt3YFpE0HGNTHr7+KNZd6KN8/enV
 wMmLp3zNexH8bsRvtjfZHptquObEqNU/jaB4i9P7Hw8gDII55G0azbALJSddXvLh
 SVAMTG83POvxx5LwUzZKr6CyXe9FttCOaqaTbLHajjrW4NtgMiF49qSL4r/f+Hlt
 a2Uf0Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaub1dr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:36:07 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-990835cec5aso214637241.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796679367; x=1797284167; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HR5VhGm/hOc33T7Pk4pcRbpLDNgfsaMkudU8M+ffvZk=;
 b=HYkpdQ82+Z+lskNRH5XFsP1sJezeYCxB3tc+g33dBPgDTNvnCY1cTImRO4QK1PqyEJ
 HjDZCCyn+ceVGYlmR6hkhJ8nbzqOOJTOKH3gM7Og8LyyF/NdHtc1Zct3bRbZhEcvPakE
 fRXonLkGThJdDIUw7EA05Q9822lVMwpQlRhdNQp9TcDgObX2BewrKvAdIS3YdWvmFxOb
 11gEP64E/40ml2AjbmmHTLP56UmRfa5Ma5DrkGEGKhM+PoozZnLBme7oUPHPwb6/qGCe
 tEtTaiyP/qooGm7n653auvXktP5jKaO67/rH+o/M29E4hxfH+Go/olfOIRs157eAv4Jo
 Qd1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796679367; x=1797284167;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HR5VhGm/hOc33T7Pk4pcRbpLDNgfsaMkudU8M+ffvZk=;
 b=zPHq2DOGTfiC2SEoLP1DyTYrzpIEXOSHpxeHyqfGKhuRvXAL75aULJxjQJPhFipk9E
 Vjzw0G0jemjytWoTH39EvdtxYE/sdzkGdYJ0d/31lJjktpdU3QMyUb0/q579WJiLKWw2
 yfKPMIJCRhGFFw21zZjtw4d3rBihcAme+r95OWLT+tTszT/AVfswQiSskRMhO4q4rZWJ
 JMNddIWp/aGAug72Va+Q1g8mGIrCWfdyVjcmuD9hyjq4gEUbbbLJr4k0FPEGE23y4pz/
 S2M6c703PsJ/YN/wm07WxpVTBq6lQWdoNKaTdjdO9L1MJOy1qQC033ZYvOqnqvD8qnrM
 UaMg==
X-Gm-Message-State: AB4q+uF2BOLRFmZR2QBgqipGRtb7/DyhWyfTijxXzFOcg20Zj+5E0uaz
 VojAiaQKCqcO1IkWtV7YCjtQ1nTq0lyuKjQi4V6UjA+ONdhmzTOEyaErycHl+1Vk7uv5zpacJf1
 7xGNvimNL3z73VaSo84oAgfHCPCG+8kMh5i2chmGG1QvPTSaQJnoz4cQ3lQ==
X-Gm-Gg: AZFdTZfgZXOWmyetV1vXqP5XxxnKlnWrPj0AFyJz7cRm7+QYcns7OxCh8JfOvaB4YvB
 vQx8Udh9LUa27tn91NK3Om4aWsfOZiQD5uin6poXYYfhgv/4p27H0vmTpiqSuF5uXIdwtUAms3p
 XFU4jFqcg2yTmMIg4IzgSjNHM77Zg8Zmk2onjHBpBj2Cg2JxdGsuZphTCBBty2KPVviJdUABcr3
 Wk/vSqY9nSzjkITQfvqsBkpsW11k118BTLnFXTbFcXkgghJjca0/noAaMADyg/OpDG4vMG7VJ07
 91PRECA2/2CBMcBBbCQeKo1ol7b9EDn8Pye9DzDKqYBxBQd9dCXwKz8flbsBj3MOyB3n+x+eMVp
 AcEqpLYRFPTFP/fl6L5bKzhWBdOxUaWN0iUcn/x/rZ26AyfsG8IDFklTPWtGChZ9LOez/ZIHycS
 TCEG40hQ==
X-Received: by 2002:a05:6102:4499:b0:7cc:2a1:42ed with SMTP id
 ada2fe7eead31-7db315b6e7bmr579637137.1.1796679366898; 
 Mon, 07 Dec 2026 13:36:06 -0800 (PST)
X-Received: by 2002:a05:6102:4499:b0:7cc:2a1:42ed with SMTP id
 ada2fe7eead31-7db315b6e7bmr579622137.1.1796679366313; 
 Mon, 07 Dec 2026 13:36:06 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm26459901f8f.24.2026.12.07.13.36.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 13:36:05 -0800 (PST)
Message-ID: <1fc95e07-bbe6-4e3f-8c9b-1e6c7550f59b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 22:36:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
 <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
 <CAFEAcA8wqNQfOMuTPRCQ3JBtKE4BHB=o6RTQFwO2b2i7Dw9b_A@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAFEAcA8wqNQfOMuTPRCQ3JBtKE4BHB=o6RTQFwO2b2i7Dw9b_A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX6+4MvHBf1AQ0
 6U8docehUlYRf584MhvVABNZpSdzOOZeog71X5CNxt3iyH1wjZ9d312hcKtBZ++tAgpxOsNeppY
 BVV4CAflr77D8N1HGBy8hmEp6yWiwiI=
X-Proofpoint-ORIG-GUID: 1wG-03Ffkek-5t_OjxQmZH3yqPho07zw
X-Proofpoint-GUID: 1wG-03Ffkek-5t_OjxQmZH3yqPho07zw
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1726c7 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8
 a=ZTXOm_CfJ7lxD7ahMEEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX/zUX02Lp2WFB
 iuN11nEEH3W9UjuOTvA/s/24spS5qg15qUuikwgpz4BxJDZQRPuYyYA+MC35FzGzW6Ju+RVI8Bx
 kGPEvvQKHF6CJcsXYSojZjuKZ11J5kViijG4C6k2JRQzAk8zVvbx4hsC2gKsXAlhEZZ09PB4XHI
 k/DKSyy18ih2NR04MOP5VpyTRbsxMIjD6kTWa7HaKQyJkqT/pmB7nNikGnjD6ZJyYsj18u2/CI6
 ujPzqChuiqP5SVDY/e0pYRvA+EHAu339tGWvvsKFL0x2z7P5TGoQlQqi1gZxY4gtFm8ksegD6o+
 QSnzUst9fAFw5DBVF4YrTTvQlGTrOFijNp9pOlpe6mus//ZBoCXldPq5RV6ZACyyBlR4mh7xOTi
 cocipyu5nYQmWjOuH1bHSdC44Hc0Ja3DLnF4HGGMLdumV9kqodctnso28B2CHW6h/fY4hmZDnqu
 KZm+BqNKaLz+8Jo7F8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070076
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 19:45, Peter Maydell wrote:
> On Mon, 7 Dec 2026 at 17:41, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> On 19/11/26 19:39, Peter Maydell wrote:
>>> In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
>>> error, we continue in the function to call net_fill_rstate() with a
>>> negative size.  Before commit e9e0a5854b6dc, this was harmless, as
>>> the loop in net_fill_rstate() would not execute, so it did nothing
>>> and returned.  However, in that commit we added an assertion that
>>> when the loop has finished it has completed handling of all the data
>>> and the size is now zero.  That assert will fire if we get
>>> EWOULDBLOCK and pass a negative size into net_fill_rstate().
>>>
>>> The code as it stands today has this flow of execution because
>>> originally net_fill_rstate() was inline inside net_socket_send(), and
>>> so it was perhaps a bit more obvious that it would do nothing for a
>>> negative size value.  However, now it's out-of-line it's definitely
>>> confusing to call it in the error case.  Return early instead.
>>>
>>> This fixes a bug where using -netdev socket for real world workloads
>>> tends to cause QEMU to hit this assertion. This bug has been present
>>> in the code for a decade, but recent changes to io_uring code in QEMU
>>> in the 10.2 timeframe seem to have made it more likely to occur.
>>>
>>> The same problem also exists in net_stream_data_send(), though this
>>> one hasn't been observed to cause problems in the wild.
>>>
>>> Thanks to Alistair Bayley for tracking down the cause of this bug and
>>> suggesting the fix, and to Travis Frisinger for providing a
>>> standalone test that triggers the assertion.
>>>
>>> Cc: qemu-stable@nongnu.org
>>> Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net_fill_rstate()")
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
>>> Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
>>> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>>> ---
>>> These functions could usefully be simplified to remove the gotos,
>>> but for this bugfix for stable and for 11.2 let's just do the
>>> simple direct change.
>>> ---
>>>    net/socket.c      | 4 +++-
>>>    net/stream_data.c | 1 +
>>>    2 files changed, 4 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/net/socket.c b/net/socket.c
>>> index 1ad03fc9d45..eb0fc4e404b 100644
>>> --- a/net/socket.c
>>> +++ b/net/socket.c
>>> @@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
>>>
>>>        size = recv(s->fd, buf1, sizeof(buf1), 0);
>>>        if (size < 0) {
>>> -        if (errno != EWOULDBLOCK)
>>> +        if (errno != EWOULDBLOCK) {
>>>                goto eoc;
>>> +        }
>>> +        return;
>>>        } else if (size == 0) {
>>>            /* end of connection */
>>>        eoc:
>>> diff --git a/net/stream_data.c b/net/stream_data.c
>>> index 73b45da9fe3..5dd766cb8cb 100644
>>> --- a/net/stream_data.c
>>> +++ b/net/stream_data.c
>>> @@ -101,6 +101,7 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCondition condition,
>>
>> Expanding context:
>>
>>   >       size = qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
>>   >       if (size < 0) {
>>>            if (errno != EWOULDBLOCK) {
>>
>> qio_channel_read() docstring:
>>
>>    * Returns: the number of bytes read, or -1 on error,
>>    * or QIO_CHANNEL_ERR_BLOCK if no data is available
>>    * and the channel is non-blocking
>>
>> Shouldn't we check the QIOChannel result rather than errno?
>>
>>           if (size == QIO_CHANNEL_ERR_BLOCK) {
>>               return G_SOURCE_CONTINUE;
>>           }
>>           if (size < 0) {
>>               goto eoc;
>>           } else if (size == 0) {
>>               /* end of connection */
>>           eoc:
> 
> Looks like it -- mistake introduced in commit 1f9c890fa3b6a
> ("net: stream: move to QIO to enable additional parameters")
> which changed a recv() call to a qio_channel_read() call without
> updating the error handling path. I think that's a separate bug
> to this one, technically.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

But I rather post a v2 with the separate change.

