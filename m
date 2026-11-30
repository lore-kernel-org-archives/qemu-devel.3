Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED630606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fjxJ99xo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b0PMQIN7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4is-0003J0-U6; Mon, 30 Nov 2026 11:59:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4im-0003IC-S7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:59:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4ik-0001jl-NN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:59:20 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjuAw2696827
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AqHBP9f7ITADgmF5YXDiVQeV6nWC5lIgRMQ4CmPMjBo=; b=fjxJ99xo6KauHRj3
 J5mr5qjSkOm6UdiC73Jyl7sU5QC2Fyy4tg8+f0Ckxxz/mgWpg3D+0mvzsWt8YJBl
 /G+EVRsO5pktdG97aEYzm4WtSFXSc6asmMn+1VhL+abLD0LLE29Ncag0zgMsQeJj
 pfAMJTOJaJWHz8xoXgGcBHWlLq7LX6RDVoOoxJcW74Zr0zJqz//otduQZdDZCQqN
 WMmNwSiXibV4Dm6xjrSx3q3QWwXKosDlgoeWDyjGBPvaIJ+SYx0lGTroO9rMDxv4
 a9GRm9HQx50fDPcub7V5XBJWfkBRurRT3e/I6p01N8B+5ecPzl0SnJ5XJaMCRrO3
 YSvDgg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hmev-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:59:16 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-99859876e19so1532743241.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796057956; x=1796662756; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AqHBP9f7ITADgmF5YXDiVQeV6nWC5lIgRMQ4CmPMjBo=;
 b=b0PMQIN7bbf6LkhgSaAr32UBb2h1giE79DidCjK1iFyyNqQUiRxv38IqYYim/JzNYx
 KgmpBAeuLwTdGkybwsgcNRTn9+egnq0F1gynzUips0dz9mjOEA2lRWrmXd0wBbAhBdHY
 76tLydzomnUvdrnx9JN/gQ5y0N941kH75KtwAKe7+o1VeyZbSvJey3l/3MRV7fShTwUD
 Bl54TPkyezMK/De0xPEQ6xj6cCZ9Ox/SxWZnlhzSJ3xyqvYKRfyRYHD1alK0XQudvw+u
 va2lelntfVTzs8wQ1x/zfJgUAMy/+5UiPFOVYRHdmc7SrJ3IjXe+PR9yBbaGOBEL1U2Y
 cIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057956; x=1796662756;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AqHBP9f7ITADgmF5YXDiVQeV6nWC5lIgRMQ4CmPMjBo=;
 b=quBmzbTJX191gop4Xdgnu7bhMTyUFTnqTG93iA6MbeCHWuuDpHjn8krsSs1xefTiZP
 ezVqGLQr/FwlVFWTr9q6a+jIT6268dX6Ff+2XQeIatSfpxsCctXft410L5qiU5/YWjUW
 86LLMaWtVwPpt8li0V8v/MZtgkLeL3IFJxO2hu/z8XwrmKGtiP56mxj9/NQqJe6WgI/n
 zInuuIS96HXGefsx+WoxPDu12gsFiaIEXb3Yz3rpxVe6hbNa4U094M1kpfFzEWEgB9oK
 gne9grAyXxZjxGzScqzU3/uVETacPNSLYR1iVMme1H51pGqAp6CzyZSEzbSbv3WOKpgi
 146w==
X-Gm-Message-State: APuU4Z+f1DdfvddkmFQ0XZTOx8lTdmN8IiMnNDdP2YPOpu1blIGUXsRJ
 eI0xkqy+bLDGeqI+JxncvFl8fE6nQIghGT9WLnTWI/99iZonlQwfrHZmns+cJMZHO1YD9qrjjJF
 alhSe/ISudonhI5NiQIuEFWirRGYFBq/VhZMQdr1h4g8emr3BXnPzxKJ7sw==
X-Gm-Gg: AZFdTZdInbyQYsdcsjOhX1DF6JRrm0axj7fpsALtlw5cR5m0cjusXEF37TNxLbO03+1
 HpdcR5hnsv92maHHczTUrA0PepGfYaxBfmenxIHMya+J2lH7L8q73Wq3b4l5NxWruaL4Q530Wne
 hkBGHWec5B3tu48LPzg887LDf1ILaupHtlTMbG4yzmUfQXxhC15+rIpSL2BSS+/Y3J9c+91skd2
 dG8+CW2RlOPbsKjMLHoN0uHUfrqfbn5LbrhplrVciFGYj5IRJCwuSF8PUfp9PtuC9u8UUY7CewD
 XGCthrUrXrT3WXk328b7uDk4t8w6hdsByf2JLt2yzoLmc2U12qH6CmIkbqPZn9Zm3tkSIBcURNK
 kM8bSQMR/izmhRzmi/ELiQ9s1aBpL95QCNSTaosjgXtWlXYEz1E564FJhjxFOA/6jrQKA5zmBqb
 xSyQ6GpEyH6PaT3Pn2nqbtIKUmP6bLIzk=
X-Received: by 2002:a05:6122:1d0f:b0:5ea:d649:d1bc with SMTP id
 71dfb90a1353d-5ee8af45319mr24489422e0c.18.1796057956054; 
 Mon, 30 Nov 2026 08:59:16 -0800 (PST)
X-Received: by 2002:a05:6122:1d0f:b0:5ea:d649:d1bc with SMTP id
 71dfb90a1353d-5ee8af45319mr24489385e0c.18.1796057955444; 
 Mon, 30 Nov 2026 08:59:15 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884a15absm869729765e9.9.2026.11.30.08.59.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:59:14 -0800 (PST)
Message-ID: <3ddb397c-733b-4344-9ce3-aaf85f2d808c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:59:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH-for-11.2 3/4] hw/sd/sdhci: Treat Software Reset bits as
 independent pulses
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org,
 Bin Meng <bmeng.cn@gmail.com>, Karl Mehltretter <kmehltretter@gmail.com>
References: <20261124073406.87537-1-philmd@oss.qualcomm.com>
 <20261124073406.87537-4-philmd@oss.qualcomm.com>
 <CAFEAcA9nFQNFs01pKHFgSxAPyZ76gEqsxHgbOwn5gcRNaS5-SA@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAFEAcA9nFQNFs01pKHFgSxAPyZ76gEqsxHgbOwn5gcRNaS5-SA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXxuK3YBONoLGa
 YU68/v28AR16uVYe/p8sT0cyof7XklPRQ+fRc/KQ0ZzKwg/I+ukk5s/MeGgJ54J5PVCgkQPCn0E
 bGuJ5HnxIGUtSQUgWfMJoAdhsdDMoVY=
X-Proofpoint-ORIG-GUID: hkvT_rk5-3sWMADIy1jFIyvB65cwdM0_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX3ASC2FmC1bWb
 1DK6e281jyHZdJ0y8fuRrjv9Y4aQJ15IqpPAGFqshjB0hLFS0DrWUCbA700WMKEqBiuKLNT/rJt
 jylUa628xOwwAmU6DvqDt2J6WosKO7HFgMxeLB67Uy38xk9Rdvp62EmsIlcXBfsowt/1md4gDaI
 HvyPRaV4PnGP7+iWkQeEPXWNH9CkWu0TBkxXBzVa3jJW+aIADYngjW6zFp6j669w6Xd51wQ37As
 2yyTVTqXJLmpHt2AQWIXr4+yPhwFZ3aGMqf/XxJh0LRbWThpYAMPB3AkCV1ak+AG0ItiqL/JKfk
 E86EQL3OpIbXaJgYLW4+POzxx+AjIoKH3EiaY1PI6JpdYufw4XiQbQXrewl5LGy3Zc+zyeX/LVJ
 zBEJdfWrTohtiSnf1WuLJkl6Gz2EOXjGyp8v/NpxUoRtQdmTHHRmc/Ln2RkVc92VXZA7yVPfyFa
 s4c4598X1M3pcdrz1jQ==
X-Proofpoint-GUID: hkvT_rk5-3sWMADIy1jFIyvB65cwdM0_
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0dab64 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8
 a=CO3JZGSksVZI-caJZjMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:13, Peter Maydell wrote:
> On Tue, 24 Nov 2026 at 07:35, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> Writing Reset CMD and Reset DAT together (0x06) reset nothing, as
>> the register was matched against exact values.
>>
>> Apply each bit independently. Reset For All still resets everything
>> (SD Host Controller v1.00, section 2.2.16).
>>
>> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4745
>> Fixes: d7dfca0807a0 ("hw/sdhci: introduce standard SD host controller")
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   hw/sd/sdhci.c | 39 ++++++++++++++++++++-------------------
>>   1 file changed, 20 insertions(+), 19 deletions(-)
> 
> +    sdhci_update_irq(s);
> 
> This is a change not mentioned in the commit message, but it looks
> correct.

Indeed. I'll amend:

   Update the IRQ line after reset, since clearing Normal
   Interrupt Status bits may deassert it.

> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

Thanks!

