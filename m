Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE66606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UO2+8Eqj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ab7Vi7qC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY8zm-000175-6G; Mon, 30 Nov 2026 16:33:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY8zc-000123-3n
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:33:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY8za-0001iU-5Y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:32:59 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDtL486582
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:32:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YHVqBrp8gMmEFzY29HtB8jLY5gyaWVXgQ8dOuUO0M9I=; b=UO2+8EqjPYNgH88t
 qhSHTOXnyxN16BNsgRpocZWP+XlZ/OywlAzyCGodLwhg8CJFda9z/9YrpskQJ/F2
 sY6fvUp5vZoLR9WvSyn9aRNXvp++UAz5r8293OcnyUk+sx1/T6+2DNWA2EF0FulK
 VSOWmUNlDMNXAI07XBHoJCLyaCI51CBUT9T8NCSZtGSM7k0IimSOO/8qQ4Fh+HEx
 cFsffP/BXocghlXktqIB/1DXK7hi0IUX6zQF1xDBpqezDGGZTVUxMooktwWrOmhC
 ZIhAL2Ks0rFIEAj9VViLgPxjhw3ZUorzkgUHSxIAEA4DttZDybiaDPr7yO3pNutC
 53rn1A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjg0q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:32:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94960bd17b5so1675170085a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796074374; x=1796679174; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YHVqBrp8gMmEFzY29HtB8jLY5gyaWVXgQ8dOuUO0M9I=;
 b=ab7Vi7qCaXoCVgw7gi4jIBr/HzgAA2yXJ+/bNhGzNwKn7qoXfUWsqjWgAdN8C0BfkB
 7NOAZE0+Ac/XTDLdP0ulb8DZQFpMlZjePW6ipL1v7P/JJI5+yb10Qr5H4P/X1tzs7Ou6
 a09bIQUU7RQjhlBtolh15B5AT/3NKSyfC9q7QY8QgfKHZA/7Kw/ZhYECDFdhbaqtEJ6G
 pIPP7c7q1FhiJfwuIZv2bWGaVUBPOweNAOERdbw9kZ6F8W3gWdkgKk2jLeip9BCu/Znj
 EHe0yuRihzcexJqRSBS2S9IciCOH0V+iZ2eJ8HlecxrYKquewR1Ll7l1XAwPX1pIaaxM
 ubLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796074374; x=1796679174;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YHVqBrp8gMmEFzY29HtB8jLY5gyaWVXgQ8dOuUO0M9I=;
 b=nEGBkql88OIK3qcMVOv99Fjt6N1vYiMuVnH3AXekf0gunnl6wRpfjle0/giDcIvcfr
 n+spAMnnTNsKnMCMhR4IYwEgLfnY38G9DWYuwS7eFQYWw2oZj2hbrc8lRAuGe+BKYqBI
 0r2Jf3yjdcYprbklZ1j3EoJMzgOu2+rZtvn97S1O24lEVN5bp551YLawOgefVjvhQcuv
 38VHEiYsw7D/c41/eDzIZDQwR3ESqomo+xpqkGBgu+5E+JSDH4wGQSi5R+UTHUSzC+IU
 k6l78ffnjBAvv0wMOW/cD9O5B3xp/4+lPh5vNaUtgR2wvOFf0Jmm3QSb5r2o4xM+B0mF
 ATVA==
X-Forwarded-Encrypted: i=1;
 AL+hErHfRJ9ado0BHavMpG2FZ6BNBO5ikWhr+AGzlt6GZVYcgpABfcsh26xhwuX9LBnmeB4CxKyd6RjVMKG8@nongnu.org
X-Gm-Message-State: APuU4Z9UB8DwhMNTd68C2OqDwYdqNtqKSllv01QCy3j0YdLRgleQC+e1
 WdCKImezK2fKSGqV/624dc+Z5QUtWU+4s6wdvW3Z8+zBrzOrDOSaeo9K4DpPMDT6s9XN89rorbU
 Hh4l3fgLpem4g07sb3JVS+6X+Iwl2Z9cbg5YHnkbm5J0/wAdifJaT1rR3zg==
X-Gm-Gg: AZFdTZf5SqZo+ahe3imHEtmxmqRlK2fTlkeF0A7yAPXgfytREw5B0dc1JXfezAKI3GT
 LN7qPpk+rBd305X7pyDw/OFDgsyo/bp2TZ0lPKYFNDZmJQKXQOHVp12EDb4ycjwvBo5wdPybOsL
 Z8you72LAw8D7NYY6vHio9r04bZ7gosRqTDB5mYwSehpArAVlm7dWt5oVoHWd4rKZBt7oAArn7g
 3dvuHp/tJJuyAY78xpQ6hnjexBR/IqVsKmol4IsOImyQaoobG9qmPJLbBPhBtuEumNYVzBj3pyY
 ZIPocV80Q2CSzXrsFjaVADYxqKFV02z0pwZN88SlNAs7oxO46YyIJNSI5yqR7p56MHJ1ILEcXC1
 zHJUbyTE3s0hFqBHdbNkk1T5wVuJwmrOlReXyQuESkZVIQ3kwCnQW2cDla5PPVV8hXdcUjkAnnq
 wwk0e9e3Clv7N74KqAikSIRgPpXnmfZK8=
X-Received: by 2002:a05:620a:1312:b0:949:7acd:3c47 with SMTP id
 af79cd13be357-949ba69d1bbmr6198077985a.0.1796074374055; 
 Mon, 30 Nov 2026 13:32:54 -0800 (PST)
X-Received: by 2002:a05:620a:1312:b0:949:7acd:3c47 with SMTP id
 af79cd13be357-949ba69d1bbmr6198071885a.0.1796074373361; 
 Mon, 30 Nov 2026 13:32:53 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab5ffcad11sm65012659f8f.0.2026.11.30.13.32.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 13:32:52 -0800 (PST)
Message-ID: <e02607ca-9ee3-48fa-a01f-5c18aa58d35d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:32:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] hw/net: at least one TX queue and RX queue
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: Andrew Nguyen <xmphyr@gmail.com>, qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Peter Maydell <peter.maydell@linaro.org>
References: <20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com>
 <f67f1bb3-e32d-487c-9c1f-6d3e5e97b053@oss.qualcomm.com>
In-Reply-To: <f67f1bb3-e32d-487c-9c1f-6d3e5e97b053@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXwAwEOLLPmSBB
 jdFMIUyoTMgtEL6Z/4PMG7l9/MRhjPmDWXTBZB/hS78C+8+l/atYgc+28O+BTdpCH+bS7LFd2fh
 fYzKHkx53i+4wEE5yNuRMoUdOOrLlxN8C6z/2FFf3l0tAr5gQi8Ien8Zrv5GanN9M4cTNV5iDOM
 2nWHrTKZqUah9H3FywDmafs4lC/ZRIJW1UFpLJcY/gQL7Py/v6oPoyScMcYYc6Sbj/e29Xhb3wH
 mPG+796nCRE4gs/0G5qmj6EpTJ9M7uHcVJhXatOn6szdZxqJn+aPsKchv7rJcr5OlGKzLoQU/Rr
 ShRuYFXE613HXd3O+ubvhFnXEsTx6HRcEziCdMai7ZHfPUkvr9M38pSwh1IBWUl36A37kwBBeIh
 0IN9YXZ75/G93ZELya030v2q1MA3B1os7azQWrL+/4NO1ORuDISxbHF+zjOy3/OAx/atRwDDQOA
 PxyS9ecEeJUq9gmWKeQ==
X-Proofpoint-ORIG-GUID: fgfIMDzOmZewVpnNcPry2Cn1PvBMxrWk
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0deb87 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=DPkJg1G2MfsHRXdJkTgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0jN2fogQZg5J
 Il6aLeArAp9ZUDTH02FlzyZyDKMUIcvat1lFv61VfJET6EuyVQhQpGXzaFLJbJ5GKyl7yyKTCrL
 flkNlQijg9niTqDqpG/5EvNBtp+ReUo=
X-Proofpoint-GUID: fgfIMDzOmZewVpnNcPry2Cn1PvBMxrWk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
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

Hi Andrew,

On 30/11/26 18:06, Philippe Mathieu-DaudÃ© wrote:
> On 28/11/26 07:03, Andrew Nguyen wrote:
>> Previously, there was no check for a minimum number of queues when
>> validating a VMXNET3 configuration. Therefore, a migration state with
>> zero RX queues and zero TX queues would be valid, meaning there are no
>> interrupt indices to validate.
>>
>> This change will require at least one RX queue and one TX queue. Although
>> there's no public specification for the minimum, zero queues just doesn't
>> make sense. Guest software doesn't tend to program zero queues and other
>> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
>> vmxnet3_indicate_packet():1052).
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
>> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
>>
>> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
>> ---
>> This is a resolution for issue #4729:
>> https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
>> a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
>> queues is accessed anyway, say, rxq_descr[0], it could have an invalid
>> interrupt index that was never validated in the first place.
>> ---
>> Changes in v4:
>> - Edited commit message to be more meaningful
>> - Link to v3: https://lore.kernel.org/qemu-devel/20261125-4729-out-of- 
>> bounds-rx-interrupt-idx-v3-1-18d377f43be0@gmail.com
>>
>> Changes in v3:
>> - Deleted the v1 commit
>> - Link to v2: https://lore.kernel.org/qemu-devel/20261124-4729-out-of- 
>> bounds-rx-interrupt-idx-v2-0-cd18eec4f369@gmail.com/
>>
>> Cahnges in v2:
>> - vmxnet3.c: undid v1
>> - vmxnet3.c: when validating the queues, not interrupt indexes, check 
>> for minimum of one
>> - Link to v1: https://lore.kernel.org/qemu-devel/20261115-4729-out-of- 
>> bounds-rx-interrupt-idx-v1-1-164891765f6c@gmail.com
>>
>> Changes in v1:
>> - vmxnet3.c: changed the RX queue interrupt index validation for loop 
>> to a do-while loop
>> ---
>>   hw/net/vmxnet3.c | 9 +++++----
>>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> Queued, thanks!

I had to drop this, there seems to be a migration issue.

First, both txq_num/rxq_num are uint8_t (unsigned) so
no need to check <= 0, only check 0 instead.

Then, if we migrate a machine which hasn't enabled the
vmxnet3, then the destination fails, loading the migration
stream and filling the txq/rxq while the devices hasn't
allocated them.

we need to check s->device_active at least:

    if ((s->device_active && !s->txq_num)
            || s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
        qemu_log_mask(LOG_GUEST_ERROR, ...);
        return false;
    }

and rxq_num.

Dropping for now.

Regards,

Phil.

