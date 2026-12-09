Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACE8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FG7UqwrT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knr/ystq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLsX-00059K-9w; Wed, 09 Dec 2026 12:54:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLsQ-00058v-67
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:54:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLsO-0001IU-2M
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:54:49 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9Vie3135513
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 17:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dx6QXaqHMu1/7bk76ZWaCVp1HGbsRVQe+xNmh+fyA+Y=; b=FG7UqwrTa8rxjG0E
 JDsipUfAk2POVEbsuY69J5wxqXTaPgeo4ncNyLHqwTa95YJ3A5TXOKxdLiufBEpM
 2foQJScwdYClggs+Jk3Xq2cGv1rTegAcZg+2oWu8gEhOJN+gh7TAMGpBg1yadnI/
 oj0iAItZjcvs7P66nXYh/xMcyDRin6ILV8ZUrdkPs+/G1IzixD1EUKRANLLRr4Fx
 V6Wb4FosvLcap3ui8Kmllbl5kDcm1IIZQv2SNcmp/cnJwdFQUQAXBW2hvMyayCdd
 WVVqn2v199YY+Paza28py59KykGrsm9e/uPn4PWnoUSv0GlolSheIzGu6W7usOzd
 Dy826w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520a75-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 17:54:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3846d5f54c1so1224573eec.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796838867; x=1797443667; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dx6QXaqHMu1/7bk76ZWaCVp1HGbsRVQe+xNmh+fyA+Y=;
 b=Knr/ystqwQybTCVEn4OHK4GIxAANvZns4Zi63ASpKRAFqVxzdr8Vb+Vdsq/RayxaEd
 LSsXhdCKQZEs7Y7bBV7hMKW4PAaA3myYvZNSuR0hjRThhRAWNoMFWVaNHdnJLoFzGai8
 SAMKo1MQCJ3k4LOVyLlhY5zufC1sOr1pvHWZDsxfuPALmkuj8Usl8gy0GTobTiCzvhCs
 Tj/3+C/zNG94ufmggF59AqMQBrY+givivIII4Iy0I0DHcM+qed/EJx+tunAYfy8W58E9
 pzKqdxL1dUTYNU9xmOy7Xn6WQggkI8I1EsjBZPdMvTH8Hi/jA3RT/ZWjqUIfx5M5KBmo
 mdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796838867; x=1797443667;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dx6QXaqHMu1/7bk76ZWaCVp1HGbsRVQe+xNmh+fyA+Y=;
 b=VQ2UxvJYk3bWAkrEbuXt7vnsEpbEtDRmMk7HVmMqctPvpF69XfjGwh0Iaf6GFUN+v4
 ShVThRyNFm9GqZQelGmZraRdQzFXuKtSdOAOh7zieroHhw2nC9+EAJlp/r9lJDrNN3VC
 4MG7D+p49oQJOoIimT/wkOvWL0cTjwrnDdIhp+wYRbEHAuIbLWEarlwKdn5voVJq9I6u
 wKktc5o4zenBJNQcRYV4VqZutsbQWgLPNyNhap3zJ8A4b0O29GaEqI/j0NH4lPsCpWDd
 1DifFYz9OvIkYmnH/Zk8i7i1fydyfuCfFHQwl3Fw3oP60NKzE5sLJ6QG7j2/dPlHsNs9
 IWPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErER6bN6IVfR6OJeAF3wa//o3b5SOXAzxRGv6vDuuFi9d4HEzk3zeMyuMEDjrlc6THH5zPmczgStiSf8@nongnu.org
X-Gm-Message-State: AB4q+uF1g6iyETxsDfMC7/tnodzi7WwypP+95RK+LZz3hTUPpTOkxmBg
 3otlvryZvE2fQYz7gWau5rYTrFGcZ5nGX9KUdeO1UAdg/cSnjQaJPQy1y6QUJvDxu4TRDhZYOLy
 vNgC4gC/CkahpSP/Y8wAazwFkC0iK+IqPJRME4ZSsTGquhMms74JpVgMoBw==
X-Gm-Gg: AZFdTZfhcNKO9gmDtWEln1m9t9ypzV+G2oi5Fq+nO7Z0Q1IeMC7z1VF1rPKvobIeLXp
 kTVDViBIfGoGoWESshw+Q+u3asbV1nfzffoLrF1+Kq4Uw+vApMfgYvYqeuEYV/G4zl343JsUrSC
 YLoHLXJL4PuCecUFz8isiaAtR5NIsHEBvhv0yCkubD7ewka4he/0UIwCq0yQfpjHldOquB9F6v8
 WBh9Mizjq75G2TW533ede2P/vbNCuZZ6mrNC8Lpark8BPnkHZ1zRc4z9cr7kgtaOtgT59oXEBZN
 B9SWPLHUy0Njts20UtMk6Be3/avYaQB7zlOZtvPw1v38vKgNoTPWyiMk1l8zSHb05iu7m1zr9Yt
 O3QsHiMR2NzcpMR3t2bBd0F74NM6x61yFESEO9tQpkWkFGeQ7z2sK18CaICY7QiHtzn+ERm788/
 4d+ub0UweLA/XP3eld5dyhUkQKxCPOmnxnoG5kgL4qAQ==
X-Received: by 2002:a05:693c:87cc:10b0:36a:270:ce76 with SMTP id
 5a478bee46e88-389bc5c97fbmr2981328eec.33.1796838866632; 
 Wed, 09 Dec 2026 09:54:26 -0800 (PST)
X-Received: by 2002:a05:693c:87cc:10b0:36a:270:ce76 with SMTP id
 5a478bee46e88-389bc5c97fbmr2981296eec.33.1796838865885; 
 Wed, 09 Dec 2026 09:54:25 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc33a0sm9533839eec.23.2026.12.09.09.54.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:54:25 -0800 (PST)
Message-ID: <832444f0-3813-4132-9062-e56d50fc80e3@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:54:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>
References: <20261112133054.1977618-1-berrange@redhat.com>
 <20261112133054.1977618-47-berrange@redhat.com>
 <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
 <axfzmoTOGTvn7dwp@redhat.com>
 <60c1e934-3052-4022-ab6e-a87c58b0a154@oss.qualcomm.com>
 <axklXxkZrDdDJjxG@redhat.com>
 <1507271d-d5a1-4dbf-afd1-768cfcb48744@oss.qualcomm.com>
 <axmVGtEO2Cvrp330@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <axmVGtEO2Cvrp330@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: X800TBq0tZWx3p4RdORyyrdeHc_RPWGi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX+sRJOq1XRG91
 z68yQnK3qZBOS02vIhA1NFMYPQBLDCIrSJYy4HL8JGRm1tLZzI5Pc6rCiqfzbowupBJD/h8V9WV
 pbNkXMtqPTrV19pwBhXv4Fx4yUqaTmNiXgTITN0q3zSKBekW4+kRsu8aIM1+2IyosPAUVjrhbWU
 gVFwZLv10nCB84hiMDIpDg/oLz1PX8EaNKCGoHB1lI8fyqCDwgVlpVrif36uJkIF1oYweC6SMW2
 arLbLlr9NxeNYn56nSdmo0EDCDkdDryJZfI+f2NZPCXhePLQMPp040N4agRlDLFcprGUWkGnBx4
 26zj1h9rABCvxnf5geCNus9nLGAJDKNVBZXMTSV9M1AbG7VW+lAV0g/g1/9wO0NZbkHiG+eQehe
 yNoWPV6+Js3X9pRkZIhWdHDmzvhR0xOhGew5jzluKseVDRnN3FxOW78ztiB+JkW5CKKz0fcyNxg
 k8UqGYwBIVzntXPezew==
X-Proofpoint-ORIG-GUID: X800TBq0tZWx3p4RdORyyrdeHc_RPWGi
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1995d3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=HNT1R743G0U-d7P5tBQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX9GVAVXEOkAb7
 bvpDZlL6NmOKYByGFzldZj4cgglF8BLrA3POTl7V+MUwYPal5Km0PNeHTIy0SlpOkrYx6nlJxPL
 IZehQUtgp/+wZKx3XZ2zAPK7xJfeLsM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090067
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/9/2026 9:51 AM, Daniel P. Berrangé wrote:
> On Wed, Dec 09, 2026 at 09:25:18AM -0800, Pierrick Bouvier wrote:
>> On 12/9/2026 1:54 AM, Daniel P. Berrangé wrote:
>>> On Tue, Dec 08, 2026 at 03:59:43PM +0100, Philippe Mathieu-Daudé wrote:
>>>> On 8/12/26 13:10, Daniel P. BerrangÃ© wrote:
>>>>> On Mon, Dec 07, 2026 at 10:07:39PM +0100, Philippe Mathieu-Daudé wrote:
>>>>>> On 12/11/26 14:30, Daniel P. BerrangÃ© wrote:
>>>>>>> From: Yonggang Luo <luoyonggang@gmail.com>
>>>>>>>
>>>>>>> With the multi-target work, the goal is to move to a single
>>>>>>> unified QOM tree that applies universally across all targets.
>>>>>>> This complements the migration away from instance level
>>>>>>> properties to class level properties, which again aims to
>>>>>>> ensure a statically defined stable QOM object model for each
>>>>>>> class.
>>>>>>>
>>>>>>> This requires that properties are either unconditionally
>>>>>>> registered in the class, with invalid options rejected
>>>>>>> at runtime (for example, during realize()), or that distinct
>>>>>>> subclasses are used for specialized use cases that need a
>>>>>>> distinct impl for some targets.
>>>>>>>
>>>>>>> It is harmless to have the 'loadparm' property registered
>>>>>>> unconditionally so take the simple option.
>>>>>>>
>>>>>>> Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
>>>>>>> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
>>>>>>> ---
>>>>>>>    hw/pci/pci.c | 18 ++++++++++--------
>>>>>>>    1 file changed, 10 insertions(+), 8 deletions(-)
>>>>>>>
>>>>>>> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
>>>>>>> index d8b117799f3..32049394691 100644
>>>>>>> --- a/hw/pci/pci.c
>>>>>>> +++ b/hw/pci/pci.c
>>>>>>> @@ -2889,6 +2889,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
>>>>>>>    {
>>>>>>>        void *lp_str;
>>>>>>> +    if (!target_s390x()) {
>>>>>>
>>>>>> It happens s390-ccw-virtio is the only s390x machine, but what we
>>>>>> really want to check here is the machine being used (s390-ccw-virtio),
>>>>>> not the target (s390x).
>>>>>>
>>>>>> Same comment for following patch (scsi).
>>>>>
>>>>> I'm not entirely convinced we should put individual machine type
>>>>> checks into the device code in that way, especially for something
>>>>> that is merely error reporting on invalid usage.
>>>>
>>>> Future example, a heterogeneous machine with 1 s390x cpu and 1 ppc one.
>>>>
>>>> What gates target_s390x()? Will we be able to use 'loadparm' on a PCI
>>>> device?
>>>
>>> If the s390x target is enabled on a heterogeneous machine it will be
>>> possible to use 'loadparm'. If the machine in question does not
>>> support 'loadparm', then this is a config mistake on the part of the
>>> user. If QEMU doesn't report an hard error there, then this is silently
>>> ignored parameter.  Even if the machine does support 'loadparm' then
>>> the user is still reliant on the guest knowing to do something with
>>> it, as opposed to silently ignoring it in the guest firmware too.
>>>
>>> The whole scenario feels pretty harmless to me even if 'loadparam'
>>> never even had the target_s390x error check, allowing its use on
>>> any target.
>>>
>>
>> The bigger picture here is that at some point, for heterogeneous
>> emulation, we'll have to remove target_info from init path for devices,
>> since main qemu thread can only hold one target at a time.
>>
>> In other words, target_info queries should only be valid from specific
>> vcpus. The rest, init thread + iothread should not access it.
>>
>> Thus considering to have a machine based check instead of target based
>> check for this.
>>
>> That said, the .targets approach stays valid because it's about which
>> targets are available in the binary, not which target is enabled currently.
> 
> The alternative to checking the machine type name is to declare
> a "bool supports_loadparam" on MachineClass, and then check
> that against the current machine.
>

Maybe an interface "SupportsLoadParam" would be better? This way it
doesn't taint the MachineClass itself, and we can extend this pattern to
other cases - if there are some.

> 
> With regards,
> Daniel


