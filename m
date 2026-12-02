Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31963606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGVXx03w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzSyJEni
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhPl-0007PG-Jl; Wed, 02 Dec 2026 05:18:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYhPd-0007O9-9H
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:18:10 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYhPZ-0003Q5-90
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:18:08 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26p3Iv2201456
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 10:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NaAluRoVmlUiGBREDynUMStWhXdZw7fixPGpLcW3DLY=; b=WGVXx03wNOukXNal
 7eg8bv5dhTyBkHsBftcSbZPvGLeYrDKrc6ETKHicQN2+RTsRjI0ZrltL0/dMRpi+
 iNV2MPSEmUhdSEyYiM3EfnyAEjXbNaHadx3HazEhTQHtbPkBVc2PsDzIA81TZb0a
 e+3O5uqNE4T+SwaKhonpkWJG2zo0n60mORhsSMoYY5dzZclhGtPMhPw858Gqzf9G
 JTQufiYSpHI60dOBYKGjqX6EX5E94LOfloBWd72LEPeTWiH5oRkTvRueNLvQy8pc
 BXpeQtcRkuWw8AWbToHb2a8HZB/+2arXjYIfsti6TRmuAZQTMAilhT8Xv8cH15hh
 jFxCuw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3ja8s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:18:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-382af5cfc58so6326575eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 02:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796206679; x=1796811479; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NaAluRoVmlUiGBREDynUMStWhXdZw7fixPGpLcW3DLY=;
 b=CzSyJEnieC0nfyLuNeiXvPONrG7M8T0JE6OQDbg7EUbImyzSgrg2rjnwQM0EsywHkG
 xJNroxoOT2sqBh1Ty7k5mf4Ms9piGEkbXr4a56Bi6wgXWNZv05JEzNZ32fGijx80NtmD
 35wfKBjBfHI61RRq/go9ZAuilsW2x69bw2Ai0rcNtS3ILM5swgh5koMdO3xZrf2c+k80
 p4qc+eBUcDXPuUsc+X4p8ScT77CaXOdmpxBZCbsjkCk5Jg4NTdGtpXTZfQRwRNQPS56B
 h/DbZWuXnqvGZwPVScf5F4RN6bQQINLf5iHxwlViJSHsFfGmuZoDbskTbnZtgcwbyOjS
 MmYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206679; x=1796811479;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NaAluRoVmlUiGBREDynUMStWhXdZw7fixPGpLcW3DLY=;
 b=P+f6rz+YqgSx4V5gHNdLB9nR94pkM32dm9YO6EI6zqU/xJdpk6cq/aFMaTpc8VtyR0
 ySAKyae9OqXPEsazrnAQFtWUSqAAVFFZomEkt5oXOPAFfiy/GsuxbVpksuXANskpNJu9
 vUG1EWq1PV0dgCXxkGk30gRFSM4X3NiFcO71d90oclQaufvCNalJaqcMU5e7IusKeixf
 +13LL/HgFhbpM3l5dYAceowZZtnFVX0cBMSzSCqt3zq2NFQbGP7Y9aU2Y9fa/FNZVV68
 HwP2HENkC7XIITWkdrWgY6JKxs/jdffnVfl3VQjNGAYwOUYSaX3Mr8yWzkjRCrI5RGwo
 5eJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHmEn5wi1rMRP0XX7fiWHEFweDva0BtBiOpotR3Do3KnBtS+pvUDz9Wc9DKrX0BstQt+8H821RuBD65@nongnu.org
X-Gm-Message-State: APuU4Z/UFnJmx7cDBGpDf5VwvyAQV+l3peFClDSeWWyE9OWYDyK4j894
 OjuFh5pH/gRjofdMKgpkHqP853XroAzR3iU5h4c8p7ccubkdkoPv9CuTrMoX9hNxxfLzir0opWM
 vToUXh1JnTyjnL3FsoVuO6ZsvzYL/KDuJBH3Fdve+3w85hMy9MdWgeBHWHw==
X-Gm-Gg: AZFdTZcMoOTMZ2NRVr8knLft1Mym63/xpJgulRZgAG0tiBY6dkAZEzSnZdgM9DHeNVl
 Q7fVgMqZP98DrnyzJ4txVlVybanhzDcYGw6Z/USY437dulC/8L79rmHJ/+Eg+YIV3oxIpLtthqz
 xpCWNTmweMrGBVqi/ADk4omX5jSBqxvMG4EkkZ92UoyyQ8Bw+SubA3vpudjs6y6ZAbc6HiF9LUN
 5vrIrVr75Icdgaqy19DhJ3StaA6GPJt48BhS8Iw3IhgyOOW93L4l4tOI3xwirSut8fM2qhi+LRl
 C5RyL3U5r2E+vz9s6M/b+gULbENi1ODyMvAJqgrKOcmk5bwUXTPdrl/D7jThH0DA5VybAQ+NjR9
 7x19Qvsq+yp4LZuzctyRcVIV5NwRkbM6ZwSpOx3AC12hq3rZhOyicroMT7aDacOW+Dk46W8h6Hh
 om+KQuNJaW
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id
 5a478bee46e88-3856c0d0961mr39250945eec.2.1796206679197; 
 Wed, 02 Dec 2026 02:17:59 -0800 (PST)
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id
 5a478bee46e88-3856c0d0961mr39250908eec.2.1796206678445; 
 Wed, 02 Dec 2026 02:17:58 -0800 (PST)
Received: from [192.168.68.101] ([187.101.184.216])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm148513381eec.11.2026.12.02.02.17.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:17:57 -0800 (PST)
Message-ID: <de3aa31c-ae07-4e6b-adad-630e7e6fd74c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 07:17:52 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] exec: Add RISC-V WorldGuard WID field to MemTxAttrs
To: Jim Shu <jim.shu@sifive.com>, Peter Maydell <peter.maydell@linaro.org>
Cc: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Cl=C3=A9ment_Mathieu--Drif?= <clement.mathieu--drif@eviden.com>,
 Paolo Bonzini <pbonzini@redhat.com>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>, Zhao Liu <zhao1.liu@intel.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>,
 Frederic Konrad <konrad.frederic@yahoo.fr>, philmd@mailo.com
References: <20260209115846.2276651-1-jim.shu@sifive.com>
 <7be3b4f7-7516-40ab-8a95-b3b4a2aea095@linaro.org>
 <CALw707rbMvg1mf1S_3qiqDWbZ0qjzgx4UJ9pUGmQODKWttKFyQ@mail.gmail.com>
 <08c5f243-5aaa-4fe2-bc71-6a3fd9a1914e@linaro.org>
 <CALw707pP_5a_EeUQLRw51nLCoFo4vKkKPGaVtJJdWEqR8K-u-A@mail.gmail.com>
 <CAFEAcA8V-eNMTF6dmR2AHwSjWj_MWaijgG_inepf62BRLYo8DQ@mail.gmail.com>
 <CALw707pb5iKy-CAnVn-npdP8NRGwaz+yZKGi2ZbjafqNLNJtKw@mail.gmail.com>
 <CALw707ozF4se+s7CUYNHY+f7xHCc5mqMiQQf+GK8eM1WrjN1qg@mail.gmail.com>
 <CAFEAcA-O1OsvisDF9CiFXvKS-2FDG=+mrxU27w+HfyQpRiF1eQ@mail.gmail.com>
 <CALw707rzojpHmatHeP5LJqhEcvd8ZiU=a2+EC23H3nvS=yZf1Q@mail.gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CALw707rzojpHmatHeP5LJqhEcvd8ZiU=a2+EC23H3nvS=yZf1Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0ff058 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=oV8YuB1CG/W4MzZqpn4HVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=pFyQfRViAAAA:8 a=6hzS8rSQS-QJ1RNth1cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
 a=oJz5jJLG1JtSoe7EL652:22
X-Proofpoint-GUID: kR9kMa_mrilN0Oq86ngMYy6vqOQWlJxx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX13Ra/MHtGNBQ
 EkkduJIy0NJIprWlaRFARYye1VKDgovbPCrnW6oJHCRD1zIyKGe9jImpH75FCRqMdszgk920gZy
 pPCAly3H0fLyUzqPMXbIl5/ISEnYJKw=
X-Proofpoint-ORIG-GUID: kR9kMa_mrilN0Oq86ngMYy6vqOQWlJxx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX6T782kY0MKzP
 xVXLoiMuu/b6AoomSiztjASjoz+Weun+L40hwcsAK6kxTzUmNWUddjwVK5aKan9Bxpxio8d4u3l
 Hofy2b5DTs5Xy2lFbHu+pQy0mTSBqw6frY3lSvg04YYD2zdKh+N8hNBuz42i+WHn4IzRrkBon/6
 EBqJ8+JHemE/gHVnAbYMb3T0NsHxEJC4BzXx8NFjwjzxgS9oI2AcK35sSqMC+ge2u4lla09+xp3
 bQO7RQmUrSF/GQ83sqQw28cvASxyvOW+VnsSOsQNdmHMUIRuH/Jyx9ddRGMXg/BvKkv9xm92i60
 ARRVy8NgHxy1WgkmGyAmVX+pSfbp+bfERnELpqA5CduJYg4E+Jg/YeVUAwlsERNoQu7Rkw8G9n1
 kiev1askKICdp2mYnTJUJl0nG8fEyQrvEqIRBW6tvDkFgWoNifD3fO7qJvrseZ5ibj8OeMYWv3g
 uYp6DA5ZDDJ8mnrBLXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,


Sorry for arriving 5 months late.  From what I read from these discussions this
patch has no blockers and all we need is probably a rebase and a resend as soon
as the next merge window opens.  Is this a fair understanding?

Thanks,
Daniel


On 7/21/2026 3:36 AM, Jim Shu wrote:
> On Fri, Jul 17, 2026 at 4:59 PM Peter Maydell <peter.maydell@linaro.org> wrote:
>>
>> On Thu, 16 Jul 2026 at 04:12, Jim Shu <jim.shu@sifive.com> wrote:
>>>
> 
>>>
>>> Thanks for mentioning it! I think re-use requester_id is better.
>>> Then, I think we only need a boolean flag `src_is_cpu` and we can
>>> rename it to `requester_is_cpu` to match the naming of `requester_id`.
>>
>> But, what do you now want it for? If we put the world ID in the
>> MemTxAttrs, do you still need a CPU ID? (There are some situations
>> where it might be useful, but if we don't need it right now we
>> shouldn't put doing that rework in the path of implementing
>> the worldguard work you want to do.)
> 
> Yes, Adding the world ID to MemTxAttrs is totally enough for me and
> the worldguard patch series.
> I just explain the idea if someone still wants to use CPU ID.
> Sorry for the confusion.
> I will try to add a field that combines ARM secure/space and RISC-V
> World ID bits in the next series.
> 
>>>>>> The whole plan is to add the following 2 fields
>>>>>> ::
>>>>>>      unsigned int src_is_cpu:1;
>>>>>>      uint16_t src_cpu_id;
>>>>>>
>>>>>> src_cpu_id is the CPU ID from 'CPUState->cpu_index'. src_is_cpu is a boolean flag to check if the transaction is from CPU.
>>>>>>
>>>>>> Moreover, I think this idea is extensible. DMA device transactions can also have security attributes like world_id. We can also add src_device field to 'MemTxAttr' to store the 'DeviceState *', so we can get the DeviceState from MemTxAttr to get security attributes. If 'DeviceState *' is too large to add to 'MemTxAttr', re-use requester_id as DMA device ID is another possible method to support this.
>>>>>
>>>>> I don't think that having the thing that receives the memory
>>>>> transaction get or get hold of a pointer to the source of the
>>>>> transaction that it then uses to get the world ID is a good idea.
>>>>> (Especially not putting a DeviceState* into MemTxAttrs: the
>>>>> size of the type needs to be kept small so we can conveniently
>>>>> pass it around by value: we currently assert that it is 8 bytes.)
>>>
>>> OK, I think store the DMA device ID in the `requester_id` is another
>>> way to keep the small size.
>>> However, IIUC, the current SysbusDevice doesn't have the concept of a
>>> device ID. We need to add an additional device ID to the device to
>>> support this idea.
>>
>> What exactly is it that you need a device ID for? Earlier you
>> suggest that you would want it to get the world ID -- but we
>> should just put the world ID directly in the MemTxAttrs.
> 
> Same as previous responce. Adding the world ID is enough for me.
> Sorry for the confusion.
> 
> 
> Thanks,
> Jim


