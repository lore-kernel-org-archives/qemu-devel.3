Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB78C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aH/+d6pj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvR26RJJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2YP-00088I-PG; Tue, 08 Dec 2026 16:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2YJ-00087n-Je
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:16:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2YH-0003BF-E5
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:16:47 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkXtb1263037
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 21:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8E3LcebX3Jf6r9JF5Lu+edGmMmhQYAWcqYZVGKj8nVg=; b=aH/+d6pj7BhoZ0lP
 gfplkS0cQSnD77QODkQq2AgCcIoEjlgDElZJu/dVxmxJyR4YN2B+hn2Ojdm61HdV
 pCJuAHs4k/pfrr53Y5qU1vJbg6vPehJtqjc9qA47nxV0XP2iJ9lyEYYtMACTJJoL
 mmkA+WIbAh5ZS6zRLO7vVSbBCLNiVAXMf6OBPRPp+urYLrxBiIzsMJ456Q00BQF+
 /M1g0r7RZOka+45qLW43dps09dRQPQ2FHBV+HJym6GVEbWAKVSRZuTpMX1m6SvGq
 Yq86C5e8bheM8R+B4tzfWEjgMB1rMFVUt7sjT1dDHlpe15JokJnyy5JqnILNZCCZ
 EdX6hg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9urc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 21:16:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844e383so56904685a.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796764603; x=1797369403; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8E3LcebX3Jf6r9JF5Lu+edGmMmhQYAWcqYZVGKj8nVg=;
 b=hvR26RJJKu9ShUYc5HAl11imLKFolsQSWpsSs8P2lh54uCl1dKH7chbodAf0KY01sN
 2Hr7Kda1Il7iC6tkaZ3o0y8MTWGCVQIv9KPX4npfaq3hoomlvvRF9e+h4JBuLTpW6wQ/
 7ds4jQ81TbhofVl/3PRzYT0bPXtrYuJ0L6ud8XltUy5ThubFassIezXk0+j/p/XdougC
 kRfdBMLLs/sNkKqnqNGbYv7v6LT5svsIMRwmjYQMKZWmzgUcPE+MSR+U9nVkPWFrBdGa
 hbBs2B1q0cxZ9JSqMGo/253tRp+Cryk2s6fg4MVvTAGvAU6lUyZc6RWZula2t2f++/0k
 u2gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764603; x=1797369403;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8E3LcebX3Jf6r9JF5Lu+edGmMmhQYAWcqYZVGKj8nVg=;
 b=lSCYcsX0UNcBTATV5oE+hmdZqwSw0IWeGi/5ArIyhbsUcn9cUt/0bwjP+O3FQ3XTH1
 8Cy3q5LHBEM//1fbC/ycQHzddG5jOJ3d9l9IujwaSHUSStrR2LLLvTg/zYTEL3SUgxsK
 wHJrJIrPOEMpQcz7LfdQ8H8HBeVsDOCmIImiM8P88Pt1GZfea88FmftKfimRW5NB9crL
 EE+gdGfr2XCbulY8pJ/klugqk7hkvKQCufYuqGJ3VKBy8G8ptgFICsOdPI/oLxfWNFB/
 oPfCN0eMKA1l9FM/80aVH1w6XGYKLQdHZlWRG2xTJ/EH4KTrpD6791qzJDzEbNJzSXzK
 RDgg==
X-Forwarded-Encrypted: i=1;
 AL+hErEwXJEnsbTPaYsN5HcfAjgaAqCWtgiYh/1ivdjxCp3typ/nYzynSnlVQSrbcKr7nVKlD1Cb9JyRw/2X@nongnu.org
X-Gm-Message-State: APuU4Z9oDy9Jr/1M2SP94xpEsFkroV4ujD4klyOpPPd8xEMteeRTIruR
 +SrZrOfFFP/CiSqeUsb8ddfm5asLmcJ9fjp2WzS1JWBALWeY3AuJZu5t0nId0Kob6bd1eyB730R
 Q4bet3tXp7q2A61xJEA19OzjEBkgkgnOcZf7he7xfTfEfNhiCdub4ijlOSg==
X-Gm-Gg: AZFdTZfOFyMQJ5yc1x0idy2MfIwCah72HYc6YTjOjZq6QS5Y33QABSC5jdUH66xy5Vk
 qTHFk7JqqS9kGW6/zRtlrLgWJZ3gYbh//IqX7W4tpqBqyoo1dpTzxAn4MdjFZGvWiprL1K2axLh
 t0j+g0gFlHlj0q7xjkyHz/BRnZXHcSrdQzEWvgNtNlH/LPYxEw3b3xkP4SciOmWpsshc+lPhO4P
 oKVmQ3vF6fcHDSXDQzhDcURLjk/ZF5wHvLKqchJlDuYo3FOFVirllzGcvIMOxW0FRWvV0d3bFCS
 DDjb6b/f+7palg6+aZySSTb1r+AwEtSsFfy0eXHyDN2aB9FHGWxW04LCAjFjD00cwN1tj2Z2wc4
 MonVU3Q8f8cC8bYi2T3py8FZmTvVkXMEzDAKSuWPm4csV6lZIoMT5rMoanIkIE9fDRdMnC6Gkwa
 QsGgWWxw==
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id
 af79cd13be357-94ac2ebf5f9mr147305385a.3.1796764602483; 
 Tue, 08 Dec 2026 13:16:42 -0800 (PST)
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id
 af79cd13be357-94ac2ebf5f9mr147300185a.3.1796764601867; 
 Tue, 08 Dec 2026 13:16:41 -0800 (PST)
Received: from [192.168.69.208] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0edc66a1sm7260275e9.2.2026.12.08.13.16.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 13:16:40 -0800 (PST)
Message-ID: <f6f140bd-6d04-49aa-9193-824c02fcf88c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 22:16:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb-host: reset device state before updating endpoints
Content-Language: en-US
To: "Kim, Dongwon" <dongwon.kim@intel.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "junjie.cao@linux.dev" <junjie.cao@linux.dev>,
 "qemu-stable@nongnu.org" <qemu-stable@nongnu.org>
References: <20261207192319.624602-1-dongwon.kim@intel.com>
 <0023996c-2427-47e0-aa76-5687e97fb1e0@oss.qualcomm.com>
 <SJ0PR11MB6717255F7AC949CFE312E7A8FA562@SJ0PR11MB6717.namprd11.prod.outlook.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <SJ0PR11MB6717255F7AC949CFE312E7A8FA562@SJ0PR11MB6717.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfXwWN2qSu4gJIv
 ZLUZZJa22kRHnXDONv0EXI0fRIZQRqFGG0io2pABddnD9IQHVg8AuJorCUe/mSNfeQfXLkqutZP
 CcXVxKxfafXB6EbH+V9Iq3tzOTJWVCKrhRLalwpRD4nd8SN/Lv+zS13+8NWI9c+YeXHT3KsRe9j
 1QUbsV41gqCMpHL2NyX5XpzYHTC45V0+4KBUm4WGSgby9YWLKxroP9Ox0too7594uxZhmxAZDE2
 Th2xJ6EdrUZi/JvEkwgC5iJmlULv+6UuhGOUXSIueFynaqm3L6+1PZ1XRbBz//PFX3JR1Adh9XC
 zfyELzWdmF2Uh0XkBRhWTyuT8N2uqXrFpeeFeAsdARWBqeWOtT+90gQOL/i6/n4KVgTb232Bwwc
 IxwcZDZwVm88w6PuhpNfrjx3HPspB/0imruYSE/nl/3OJX/B5C1LfTxpttTLKYAjb4sZGt9Lv1R
 GQTBGdXsHCk+kY3yM1Q==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b1873bb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=QyXUC8HyAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=LNwBRxhbI06ialGOlj0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: fCFLcz5m1Tm8o6M4uVCKgoOmp9hBj6dt
X-Proofpoint-ORIG-GUID: fCFLcz5m1Tm8o6M4uVCKgoOmp9hBj6dt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfX0bj7nMj9whsH
 38m8QT0cC0QcMSRr0yIueBw63BwDntYglBvZ8Gar4/ruk2lcS8HPnqXTR8zE+FuxKbCP8CTYSjb
 G6iQC14wis3VTHwrsr2hqQ0NwuMKmDY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080077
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

On 8/12/26 20:26, Kim, Dongwon wrote:
> Hi,
> 
>> Subject: Re: [PATCH] usb-host: reset device state before updating endpoints
>>
>> On 7/12/26 20:23, dongwon.kim@intel.com wrote:
>>> From: Dongwon Kim <dongwon.kim@intel.com>
>>>
>>> A usb-host device can retain its alternate-setting state after a
>>> device is unplugged. When another device is opened on the same
>>> usb-host instance, endpoint parsing may then use the stale setting
>>> against the new device's descriptors.
>>>
>>> Reset the device state before updating endpoints on open.
>>
>> Maybe briefly explain why we choose to reset on open instead of detach?
> 
> I think reset could be done in detach as well. And it won't cause any functional
> difference. However, having it in open makes more sense because it guarantees
> clean state from the beginning. Do you see any other reason that I am missing
> here that should be captured in the commit message?

No. Reworded as:

   Clear the state in usb_host_open(), before usb_host_ep_update().
   Open rather than detach: it guarantees a clean state from the start.
   Share the helper with interface claiming so both paths clear the
   same state.

and queued, thanks!

> 
>>
>>> Share the
>>> reset helper with interface claiming so both paths clear the same
>>> state.
>>>
>>> Cc: qemu-stable@nongnu.org
>>
>> Fixes: 2b2325ff6491 ("use libusb for usb-host")
>>
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3189
>>> Suggested-by: Junjie Cao <junjie.cao@linux.dev>
>>> Signed-off-by: Dongwon Kim <dongwon.kim@intel.com>
>>> ---
>>>    hw/usb/host-libusb.c | 18 +++++++++++++-----
>>>    1 file changed, 13 insertions(+), 5 deletions(-)
>>
>> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> Regards,
> DW


