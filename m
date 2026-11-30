Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5185606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i9S67Syj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avz6WKDP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4fG-00012y-Kh; Mon, 30 Nov 2026 11:55:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4fB-00011U-3F
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:55:37 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4f7-00067D-9R
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:55:36 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjsuX3116171
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:55:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +X3UUlf07zPFsZr8pMGkazfWTMckG1PSVLHTLlGsz0c=; b=i9S67Syj8DP9X9v6
 sUnAOCJlQq8KnHWavURbSWUgbIgxGXWwH5JmQGXpTsMwNJ04A3PdW6rj2Y2yL0Ay
 h79vRU7h4wCPegatvbUEFifAQB+5Ley7cG4urk7nTl4L7VUwZNxZsxLr8xvsp9Qz
 xVWbo5MzrJx/OU9Ving0o+td7t16XbCg6tRcFIBJevQC+ClravhZ2wIyNeBBaG2R
 k5lkDOZN5Xl7mqPsFraN3t2z0+XF6n5iJXuWmLB42TgHsxJIEgy27kLZ7dyQFVez
 tdBPWQQB0q2NFOxN1NRev4nF9l/iAv6ZoSkBcL1wZpGjqPTGAPOq90ofucfoNSJ6
 qLOaew==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt1sm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:55:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f20addba1so1589221185a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796057730; x=1796662530; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+X3UUlf07zPFsZr8pMGkazfWTMckG1PSVLHTLlGsz0c=;
 b=avz6WKDP+l4SR8nYczlbUGI8wSPnFJhWfAbNHXMU2rYKUfGRpgJplxakTN0Zdkl2Z8
 KsYE44DaKyZ/fW7Z+DarOSxG3yLNs7ln6y2qHC1OICOjMHKjwl/Wfh7rDYS95E1yDFLF
 foCLaN4fJqsbHQw8Cq9XrHzz7hs+eX5zeDnqqaSZnudMkAubAHTav7az6YFNvgXMkYPh
 l5nK5ZtAhW4AXKUYegC6AGpfFAXWRbozGPg+PNMym0F/1HNHXryswJP9EDETdf9b15Fb
 ngOMFMBMnLQEpyjlHDiN1fNvYv8VsFib0OuR/iwa/noF+lmYFbP+OqhFmvjE3riRHIf/
 2PlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057730; x=1796662530;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+X3UUlf07zPFsZr8pMGkazfWTMckG1PSVLHTLlGsz0c=;
 b=ua6KcWaPts6255BaabzVem35+lEVAXzsMdY5qaEHFTZcn4lOco4ppSbvEHYEdxKvVW
 AYYlyClVhzrYTzAM6ujXLxDVYEhfwLlB1lNff6T6HB5lGw/qrp+TH2Cg2um7zmr4KKgo
 lO057HLQosp5usUsDljtQBA0ourJKJQx80kpsT6dqtFPs+1vbZlqULsI9/tvOgDrOGBe
 7ojfUBOBZ6H5K9kmsYxQayTBCpucGu5+BXa1BHDrrHtaDePpDxPhVhY/80pXxQxgBLyk
 FaYEVz2HPaWkJT5jIZJ/IVyxZtwHr7mKfqWQb8YGzG+zq1UAhEap5QMdiMs6y7Ey1Vmf
 J7xQ==
X-Gm-Message-State: APuU4Z9BF+3w0d2D+PMe9OgvvZ4fwG8FO7brKKiBjOFDBC/6yKBPcdPa
 XHkCxKgTc3GONbnykJPQE9CAE0UXec03P2HuKCj9dYG/yrglB4c612EsD47ycTBt1EdvvM2Ug2P
 sFLjnndh59nPSD6byN4APpd3+gVocqrMiM+aJNAcCPFTPbkC0z42TgrP1yA==
X-Gm-Gg: AZFdTZejNhcvg5uYKHOM47rVPrPBjxIKUWVyWKx6ifLhGAqydQvbBh46/Tfi4lwr2Iy
 WIbiQoLuZh1lhGXLYVjYIWJSHvfTYrUKSY6i/+lBAGdGQOz38IsRO5RXdqGkvz58LJ8E9C5dsKU
 agnvKkKHMI9CWsHUA13aclOov9bhJ2JYkwfAoDTgGKqn2X0QjPb3mZimXEk8bY7ThU78dEHfbbf
 4vli5n0bqWTSGp9ChAEM8MLV1tRw3d/QVKeEsDGHTSD0+JLyhpYmFeCs61yZl2wy8eXrLkDvbOH
 sg/fR0lWsWkyAXxe5D3EcVQpO0UD1bSCqD8T5xTLjdIHBC+0P87e6S/ZOpeoBwlts9ZjReCbXud
 TkYSTqeMi1arFIV/6V8OXecfZjSdbkxdBozykQPQjwm4oy1N48YgjTfhvG2ZMNPNXYzWDIi14AZ
 8yo2fR9cVZ/Dr6UpBx8dZin4Xl1jlQ3m0=
X-Received: by 2002:a05:620a:4413:b0:944:1fb1:690e with SMTP id
 af79cd13be357-949baa03ceemr6140563585a.63.1796057729731; 
 Mon, 30 Nov 2026 08:55:29 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:944:1fb1:690e with SMTP id
 af79cd13be357-949baa03ceemr6140557785a.63.1796057729225; 
 Mon, 30 Nov 2026 08:55:29 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm68906518f8f.29.2026.11.30.08.55.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:55:28 -0800 (PST)
Message-ID: <faeffe30-1374-4405-b206-3887401a6ae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:55:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH-for-11.2? 2/3] hw/block/pflash_cfi01: Allow zero-count
 buffer write
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org, Kevin Wolf <kwolf@redhat.com>,
 qemu-stable@nongnu.org,
 Daniel Skinstad Drabitzius <daniel.drabitzius@northern.tech>
References: <20261124185556.81132-1-philmd@oss.qualcomm.com>
 <20261124185556.81132-3-philmd@oss.qualcomm.com>
 <CAFEAcA-cCgtPvJmqnwCw7PV6EcdheXLTQxt4JT7MW5J1G7oJtw@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAFEAcA-cCgtPvJmqnwCw7PV6EcdheXLTQxt4JT7MW5J1G7oJtw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0daa82 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8
 a=XnQB0uMNewl15h-D0eAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 7a6BO_wMn7vNhmR1oZ9Z8H7EpmNYWuEe
X-Proofpoint-ORIG-GUID: 7a6BO_wMn7vNhmR1oZ9Z8H7EpmNYWuEe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX4IKC6GShBYZr
 s0R+cRCfTiCl8fGCglKU4ErwGF8w7nqzCZBhDoBrC9K2s+VWEuBl/6RAqBs3mgCzPliNJ0o2BwL
 CVkLM1kuDpzgTgquk6Hck9zOS4ry/WY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX4/39cldwLQL9
 a8UF3FJNdL5+dA9j0Xq7T+1WMDj6d0O2Yd/3GVaTqRXJlLusiU5NvaMDXs6h/kve3bqqBa1O4co
 6xVxIIE+6SItq8Md+YiezMs/2y/ZEOFpHVqEkS6QZ5vbth/P2p9+r8ZSRZVQLw6BkwbLIZQxyJW
 r5nNVtE80VCpB98SblXAMQWqKYuXUgLyzI1ddcR3H53bhJrW4481EfD3dYISN3OYy6LSu9UvJDo
 BZ9oYS7wAZpdRH7tm4gQVkWIzIlTEgtFFiZl5+hzP2BwLMS0+uRWqiMuJTVfIE4FKOrepPx3ReA
 zVt4cseSwb/2gPUtX5JKwPtX2uJsYzc2EJZVbaEJym+HUjkMYVIazBdiqJMbzBjowV1MMZSfaHt
 XAcf72NGi+pzeQSlycK4ouuIn9O6P2BFa2ahgoFsyz3vVkVtts0QFF5N5gwtjm5sLLPJmQGuMWp
 nWR/zF25uznsesTEmhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:16, Peter Maydell wrote:
> On Tue, 24 Nov 2026 at 18:57, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> Linux's Intel CFI driver emits a zero count for a single buffered
>> write (one write cycle, at any bank width). The block update buffer
>> was only started for non-zero counts, so the data was rejected with
>> a programming error. Enable the block update buffer for any count.
>>
>> Cc: qemu-stable@nongnu.org
>> Fixes: 2563be6317fa ("hw/pflash: fix block write start")
>> Reported-by: Daniel Skinstad Drabitzius <daniel.drabitzius@northern.tech>
>> Suggested-by: Daniel Skinstad Drabitzius <daniel.drabitzius@northern.tech>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4111
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   hw/block/pflash_cfi01.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/hw/block/pflash_cfi01.c b/hw/block/pflash_cfi01.c
>> index 78cb221ddab0..72c544dee8d2 100644
>> --- a/hw/block/pflash_cfi01.c
>> +++ b/hw/block/pflash_cfi01.c
>> @@ -605,7 +605,7 @@ static void pflash_write(PFlashCFI01 *pfl, hwaddr offset,
>>           switch (pfl->cmd) {
>>           case 0xe8: /* Block write */
>>               /* FIXME check @offset, @width */
>> -            if (pfl->blk_offset == -1 && pfl->counter) {
>> +            if (pfl->blk_offset == -1) {
>>                   pflash_blk_write_start(pfl, offset);
>>               }
>>               if (!pfl->ro && (pfl->blk_offset != -1)) {
>> --
> 
> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

Oops I thought it was reviewed and merged with the rest
as c12cd67241c77dd601f62004aacd02a636ecb07f. Thanks for
reviewing still.

