Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDC6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxUwGrCg;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bI7+jk2q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLQ0-0005XC-KC; Wed, 09 Dec 2026 12:25:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLPx-0005WO-7p
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:25:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbLPv-0008Fn-3R
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:25:24 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Eds7x1658547
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 17:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QCSIRA+IaQH3M331x6dGaGaAK3MA4RfPnomT1DvZt4g=; b=TxUwGrCg9CzsFIh+
 L2OAwW2tiYaXYrArOyfa3GEOfYqYVYsmB2qRFllXBNqkSn6Rb9OrHbImI0WVe2Rs
 RmIcQiHHBTOhcDOpkHCbjEvWxouiJ/MUBRUizf6rmp5kaRxpDwVVf7S89XJpLDbV
 NZJGrUWBn29t333pFQ9sWeGu/3CY+7EHlOTr48e2hsGnfqM3uILnLOK9a1+hAZDa
 QaZYVVQlP3NKHzgAD30aW+LPGJkp46qCRINlMyNxJQr7BOZIPeQS+rhbz0tTzm4Q
 hEJrVVcNKFpF4f+RnvR5eWhYXlOJm3hxRMcn8Gd9hOFwHavCEKWymzv3+amZjCHU
 MQrnEQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8ufp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 17:25:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so1458714eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796837120; x=1797441920; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QCSIRA+IaQH3M331x6dGaGaAK3MA4RfPnomT1DvZt4g=;
 b=bI7+jk2qTY6KxpD3aIISUAKGUBaDW9aAU9wDzgzoGcoRoUKYU6ZfEBmzfpTThtAcNX
 TJiHEaN3hCVzHBwuSyFJYrwsv+hm64ZbXc4rgDiihKa777M59RK7DB/0QaceKfNPRUaW
 0R4rhTHeq9VKisN0O5PJ3n2tU2vbnBFnZpbxwXga4yedIrRDCKhvoTsIkP/RYgLkssr2
 d5RThdZc2ZpYyCJdMpKeUrCWhc/6GxS7efCO7M/8Gl+eZhtYKivjnFAmKe3dgwrjwhxq
 4Vrq64fwWSoJlPTqSpWGmRM4FH9C/zWtxDszudW+P67zL1q9WvSCBa/lueOPNNHRVQyG
 FTWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837120; x=1797441920;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QCSIRA+IaQH3M331x6dGaGaAK3MA4RfPnomT1DvZt4g=;
 b=W+DVLsZxN3IR5BF7LaE/f2wfb7VBuX22Mjh/lTvl6byNJazKQFnOOisINMPsuDzrf4
 CnXwDHpqJZMRVSHm3z5VyFdBNDwOQa5OgQ6cDPiPxx4mMRQpse0isRdE3R8/kzbbwbic
 8qxh6tS128lV6pvfxv3kx3L3ErM1xjYMYnwIucHYmbwc3QFnbqzsbTjD8EswYDXiwIpf
 eNw0Gg+PxqHBfrOm/ocQHhWOhaWXzQvZdvdDg0gy38doL2UMS+PvgZMsvjiGuumgUuAu
 JMpoAD1yJeqPLtJu53f6XGszd8Nte6zTzCjEddi4Da9fakb4Uf3clRphym2wGoDx4RIr
 ocGw==
X-Gm-Message-State: AB4q+uFwRBEHppSsd0F0XYACs5nYMdIMGRMIHxF01v3WPDXFVv5mznZo
 nuDP16XsPsDN4O3rMBvBQrSjeVPiNLXXbKgn1u3ixVulZ+/dKLYvs+NyCQqTdgT+/M4ThE/ms+P
 rZL6O71ApCdSKnQPkfO9PRoGoCJmvKV2uNPIStP/nV21fTjg7anCywMdepw==
X-Gm-Gg: AZFdTZdIoGteBMAAjtaGn8S/4EkrTdGT2MPV2+EZm4/xXwmHJo9NE7hVSQPoekU6NWN
 euNiaFH5Ob6RhfYLL+cK/lCdi9eD/h1rP/wy357EHNOUu0ARghcePHdWw8VTCnTtaMXoHE5QYJC
 UessatK/kgc2zlTMXmHf5sWs7M2ERKf61nT46SvfaYDXupWnfeO2fhfuliFKTpzJa+GUzzKbFVc
 9SeBZFOgo4TniSnkGxoZPC6fbhjwGEe7SLwY4xSG/+53Da0B8aDjgpSYWtft8l4kznZ8XpWIrZm
 OY1Ic7FQ1Yo1mQyFxCaB9TQWKNzS5y/8njHwBeSPPb/jUISI33mguULX3Je32lzkPoTCt2mDly3
 dAqkLWDsZx0vVNHDGFhpAtESLr5/uYOGbMOGEZuAIIFIq5t2vvauIRIiuKSseyEWWMMSVf3wBCL
 4plorpqxZz0clU4Uv9F0Ub2Gri6wsV0TCDUrGFpZfX3g==
X-Received: by 2002:a05:693c:8646:10b0:387:492c:9c69 with SMTP id
 5a478bee46e88-389bc3a1a00mr3277270eec.36.1796837120205; 
 Wed, 09 Dec 2026 09:25:20 -0800 (PST)
X-Received: by 2002:a05:693c:8646:10b0:387:492c:9c69 with SMTP id
 5a478bee46e88-389bc3a1a00mr3277254eec.36.1796837119692; 
 Wed, 09 Dec 2026 09:25:19 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef2683fsm11065471eec.9.2026.12.09.09.25.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:25:19 -0800 (PST)
Message-ID: <1507271d-d5a1-4dbf-afd1-768cfcb48744@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:25:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>
References: <20261112133054.1977618-1-berrange@redhat.com>
 <20261112133054.1977618-47-berrange@redhat.com>
 <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
 <axfzmoTOGTvn7dwp@redhat.com>
 <60c1e934-3052-4022-ab6e-a87c58b0a154@oss.qualcomm.com>
 <axklXxkZrDdDJjxG@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <axklXxkZrDdDJjxG@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX20iQ+3k3iJuO
 0HTITQQOk58RQMGGzmR4QFYeFIwiLakCBc3bd2ROZIMIBsIGXarZk333VDg8mPfYiX2D7i+uVPI
 V1CS/aFGiiN0UVpU4JrS/n6qFnN6FQU=
X-Proofpoint-ORIG-GUID: 4SETqN-sluy4oHSLu2QtcYXTeeOGzQIB
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b198f01 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=EFF3K9DbF5ex7NZcZXcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 4SETqN-sluy4oHSLu2QtcYXTeeOGzQIB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfXzIwGyTSjmzC+
 O1qVKnzPd/nORRm9OQVlnXjL3L+5JfmSJz1V+bdZC7cKPz9bz6E5OyFEdDCIZamq8Pm3OuORBNZ
 CEKI0RQI/rsibHpXnkWOKHmj6j0XNVOUl/7KgaV5TjO8QtE7Ik6OXJ9258hbCltqnkWG0dunSs5
 dlKFGbG1e3Hp9pf04aLHumiapBn1gYNO1/rblZ3pR2Ug5EX0NoYdfPaBZ0gPJgFf31XjIYQwYDg
 SHpIQXgyQAKqpiFFn8CPlOpdx0zttSeBTkSOkv+5o3UfLT0dej91M5GpNPOcNVlTWO3AIZgugeH
 Cb/0CRG4bXV75zAMfVr2aYfk4Tt3Q78ZSVab6qc0uU6DkCsRS1w0xB2ZCTWltR79EetRM3ovKpx
 p3cjKT/+6bOLJ/Djnxqed76SwaolwwP48Hml5tpzWpyb/TplHytfO9BuVNjy8PsAoK+PMYQPz6Q
 dVRIAC2uB5kXFk2EwJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090065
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

On 12/9/2026 1:54 AM, Daniel P. Berrangé wrote:
> On Tue, Dec 08, 2026 at 03:59:43PM +0100, Philippe Mathieu-Daudé wrote:
>> On 8/12/26 13:10, Daniel P. BerrangÃ© wrote:
>>> On Mon, Dec 07, 2026 at 10:07:39PM +0100, Philippe Mathieu-Daudé wrote:
>>>> On 12/11/26 14:30, Daniel P. BerrangÃ© wrote:
>>>>> From: Yonggang Luo <luoyonggang@gmail.com>
>>>>>
>>>>> With the multi-target work, the goal is to move to a single
>>>>> unified QOM tree that applies universally across all targets.
>>>>> This complements the migration away from instance level
>>>>> properties to class level properties, which again aims to
>>>>> ensure a statically defined stable QOM object model for each
>>>>> class.
>>>>>
>>>>> This requires that properties are either unconditionally
>>>>> registered in the class, with invalid options rejected
>>>>> at runtime (for example, during realize()), or that distinct
>>>>> subclasses are used for specialized use cases that need a
>>>>> distinct impl for some targets.
>>>>>
>>>>> It is harmless to have the 'loadparm' property registered
>>>>> unconditionally so take the simple option.
>>>>>
>>>>> Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
>>>>> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
>>>>> ---
>>>>>    hw/pci/pci.c | 18 ++++++++++--------
>>>>>    1 file changed, 10 insertions(+), 8 deletions(-)
>>>>>
>>>>> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
>>>>> index d8b117799f3..32049394691 100644
>>>>> --- a/hw/pci/pci.c
>>>>> +++ b/hw/pci/pci.c
>>>>> @@ -2889,6 +2889,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
>>>>>    {
>>>>>        void *lp_str;
>>>>> +    if (!target_s390x()) {
>>>>
>>>> It happens s390-ccw-virtio is the only s390x machine, but what we
>>>> really want to check here is the machine being used (s390-ccw-virtio),
>>>> not the target (s390x).
>>>>
>>>> Same comment for following patch (scsi).
>>>
>>> I'm not entirely convinced we should put individual machine type
>>> checks into the device code in that way, especially for something
>>> that is merely error reporting on invalid usage.
>>
>> Future example, a heterogeneous machine with 1 s390x cpu and 1 ppc one.
>>
>> What gates target_s390x()? Will we be able to use 'loadparm' on a PCI
>> device?
> 
> If the s390x target is enabled on a heterogeneous machine it will be
> possible to use 'loadparm'. If the machine in question does not
> support 'loadparm', then this is a config mistake on the part of the
> user. If QEMU doesn't report an hard error there, then this is silently
> ignored parameter.  Even if the machine does support 'loadparm' then
> the user is still reliant on the guest knowing to do something with
> it, as opposed to silently ignoring it in the guest firmware too.
> 
> The whole scenario feels pretty harmless to me even if 'loadparam'
> never even had the target_s390x error check, allowing its use on
> any target.
>

The bigger picture here is that at some point, for heterogeneous
emulation, we'll have to remove target_info from init path for devices,
since main qemu thread can only hold one target at a time.

In other words, target_info queries should only be valid from specific
vcpus. The rest, init thread + iothread should not access it.

Thus considering to have a machine based check instead of target based
check for this.

That said, the .targets approach stays valid because it's about which
targets are available in the binary, not which target is enabled currently.

> With regards,
> Daniel

Regards,
Pierrick

