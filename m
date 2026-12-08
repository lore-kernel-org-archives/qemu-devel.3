Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE810606A333
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ih70b0ZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRtlLA32
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawgR-0003Vi-A9; Tue, 08 Dec 2026 10:00:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawfY-00034w-76
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawfW-0008EA-7e
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:51 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkAiP3767737
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 14:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 L/F/reaujUXFau9My6DGjGcA6NVUbYf9HKwn2mO9Dtk=; b=Ih70b0ZMQHX8t69l
 107/HJhYaP9mtWKA5ahmCzQIe43Y7/qUiMHV0mJvM6Vp4uyLjfPVTt803JMT+qUM
 wGKM6NYLuZZVUUv4VzMz+VWlwF3l8xHhleKqZ8+msPbdvENETIKQWMx1I2DgXmoO
 EMFZXWtG2XswGd0n8zI+NsdOVcM4alaA+gHQHL4PJrC9R7Q6qeQYgi88vUUNZFyp
 hb8EEOMplYKyrjHZNmPeBzjS8oddBzu1lml5sf8W68JL7uHiR44r5hfQT22T1Lr+
 qxRblb7wwMzuHjVwCOIsy0nbpLsQ+iRoTw84HFtSNwM1PqGLnh500IhlDyIH57DA
 uxavlQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n9dd3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:59:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f26dd2165so1225976485a.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796741986; x=1797346786; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L/F/reaujUXFau9My6DGjGcA6NVUbYf9HKwn2mO9Dtk=;
 b=jRtlLA32+4RXkF118y2dUWzQ/+SK5rCSJWihgRbhcOVlQ7HjhqwEOgUlqoe968i5Ta
 CdE8fXWI55/Uuf+IMnS/AX8y1D0ycAbWDHC5mM8fzSzA8fmnzj0kNhXmOZzRbICzAcZj
 ke3kFjqcxxVqomOmSgTjM+fwwSPJqJ89N1Xy8WzpAn+ip1Fc8yoj+RP+UECt9hdBSeKR
 VRodkxEjaAQxzOcY99Pd5FUkgBkqiy0i3rWRLoEMJglaY7RBq1aXsVaS2d1JZ9HmTQNG
 EU+2SPC0Fv7XRQlOaXPcRYBxuYx2w11fQSxHQRNKKQpUQzEqCgr7eCjxktKwN+dneAXE
 aCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741986; x=1797346786;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/F/reaujUXFau9My6DGjGcA6NVUbYf9HKwn2mO9Dtk=;
 b=EU97l8Uemr5YNegYvOm/CtlmVpB0CI6JbBLoUb4E0AQCsZwQvWf1NEySCasyhn8BjN
 ewak46BfQIwKoVA6liF93ZhZqyhu3336JOQfehuCiUmwM+zvKYv813SfXfxvP/G15S2V
 mUX7bNksmkxd2Fh5xbfGgKg+H2SUu6S/ftALNYJgEGrt2u5D00UE9cywLAa1E6WNbIF7
 Lf+woprnK06SE+IM7xanuDVSBulYmfCmu9pCN5sV+jaRp0upTlK7gciv8DaYuzzbo8hk
 oz28qm2La6l0ny+QO5u2SL8bAQ/KXjiBON8InJk0Xisy8nUbuhTisjOq+fVzgBGFdD+b
 +K/w==
X-Gm-Message-State: APuU4Z/hjXWcI+TtvRZ9fB4XQ+VRRrULVCpW1AzxQ5FJZvTv63hslyna
 Xxcq21QQHvR4DU+Tp9wOzNWOwSr4V8irqb8WRqRXHhH5u7nr8w6t17TczoxVv8IP/XOlJx5pQT6
 Tn/aDv1fIeUXh8GYv1CbEWDN89pcMKVNBdz1sbccWtSj9m5L6tgrktupwhA==
X-Gm-Gg: AZFdTZeW4SJgauhoPrjtQtq56RcT+N5Vew+RaQU1AMhp9chxd2lt2YB9UTfP0epFa9X
 tDRZzPUVtnQsCEYTVtCNfbfketzwdMEHipPgUkdQS/lSpszPHTcope9zY6NiIlHULkXWJ8OFCB2
 43x6GnIQwBoPzEXaVksk1Kbre+CvbUH3QI2aDNgvZq8BH8DlxbC60lICTemzKB1f0zYUo1wqbCB
 XAaXRZ95sAla91+MRmfJfj3i/e+OnqS6mb0REeWbGhijE+ZUnibqbTHxFywy1DqLwGPv9UUzwAg
 0nS7V6OscnyCEBMmFxMGHeifM1P170s88HbSeyji7bTckPbf0R7lj6gxDsFT19xd7AZAw/Xw9U0
 hG0Bnb79AVfgL1NkqbNqpmYTtes86+hh9CPs51bt+JsW1FJHSziPcnp74bG6nVvvlCG2AGun2nJ
 3APMrOYQ==
X-Received: by 2002:a05:620a:6404:b0:93e:c12c:fbb7 with SMTP id
 af79cd13be357-94a82f141abmr2169034085a.68.1796741985560; 
 Tue, 08 Dec 2026 06:59:45 -0800 (PST)
X-Received: by 2002:a05:620a:6404:b0:93e:c12c:fbb7 with SMTP id
 af79cd13be357-94a82f141abmr2169030185a.68.1796741984997; 
 Tue, 08 Dec 2026 06:59:44 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc078a155csm50205935e9.0.2026.12.08.06.59.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 06:59:44 -0800 (PST)
Message-ID: <60c1e934-3052-4022-ab6e-a87c58b0a154@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:59:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
Content-Language: en-US
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, Yonggang Luo <luoyonggang@gmail.com>
References: <20261112133054.1977618-1-berrange@redhat.com>
 <20261112133054.1977618-47-berrange@redhat.com>
 <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
 <axfzmoTOGTvn7dwp@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <axfzmoTOGTvn7dwp@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ziOOT1gPBaS5tw_rziGFlMrLOE_TfR97
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b181b62 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=RDmJaev8tGlI4lT3XbAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXwCds/27pEs/Q
 XW6JYxoG+iGwnrmV4WIGKGwV4XRsED3k2jiaKgtSJbj8woEaIF60dvdiCYvKf2f/jnOXpV8RYzG
 5PC+jpzIambkfJJbWeCxzvI1NgIOr/E=
X-Proofpoint-GUID: ziOOT1gPBaS5tw_rziGFlMrLOE_TfR97
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX6FLzDrpvdsob
 AOLw8l8Q1Pc+aLx5+9BdjN1uA3ZAbt1Vj6RaGU6oqek7v08TOFpMv7M2sCYZUktjB8wUAYEltq8
 FbUXciHDofl6SZo6HyOOiNSTqKYeyjZbCecEIY7w+FMj6YFDaJInKOM19Hei8u2Vj6x5RIRVdEJ
 wrRT8LcZ8h/2xHqTmVgjzub7/4GVlWOnIswkCmGmDr1eQkQDply2CkPCjyiZvsOitGndxqlbCyM
 R00LMHPOX/iYb/QBdG40p3pvbbjR1BjKMFpHk/VzUHATxfS/MxjV8Ei2hDZkzsH/xCDHDkrVPwh
 l6QPyUwsn1dlTsb9NRhHxFVPETWBIBL1iMJJrtTITVeXIEl6aCgpvpTclIr0MBNafXN1fjDoXIy
 DBpp69tLRhl3D/bEJoGCvGR72XDCCrZ2/gaEAnGA4m2ZUgbkHMw2BhpsEgYOCws7w5l2eU9gBY1
 lPXQB6YxLRUs06j7Npg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052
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

On 8/12/26 13:10, Daniel P. BerrangÃ© wrote:
> On Mon, Dec 07, 2026 at 10:07:39PM +0100, Philippe Mathieu-Daudé wrote:
>> On 12/11/26 14:30, Daniel P. BerrangÃ© wrote:
>>> From: Yonggang Luo <luoyonggang@gmail.com>
>>>
>>> With the multi-target work, the goal is to move to a single
>>> unified QOM tree that applies universally across all targets.
>>> This complements the migration away from instance level
>>> properties to class level properties, which again aims to
>>> ensure a statically defined stable QOM object model for each
>>> class.
>>>
>>> This requires that properties are either unconditionally
>>> registered in the class, with invalid options rejected
>>> at runtime (for example, during realize()), or that distinct
>>> subclasses are used for specialized use cases that need a
>>> distinct impl for some targets.
>>>
>>> It is harmless to have the 'loadparm' property registered
>>> unconditionally so take the simple option.
>>>
>>> Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
>>> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
>>> ---
>>>    hw/pci/pci.c | 18 ++++++++++--------
>>>    1 file changed, 10 insertions(+), 8 deletions(-)
>>>
>>> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
>>> index d8b117799f3..32049394691 100644
>>> --- a/hw/pci/pci.c
>>> +++ b/hw/pci/pci.c
>>> @@ -2889,6 +2889,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
>>>    {
>>>        void *lp_str;
>>> +    if (!target_s390x()) {
>>
>> It happens s390-ccw-virtio is the only s390x machine, but what we
>> really want to check here is the machine being used (s390-ccw-virtio),
>> not the target (s390x).
>>
>> Same comment for following patch (scsi).
> 
> I'm not entirely convinced we should put individual machine type
> checks into the device code in that way, especially for something
> that is merely error reporting on invalid usage.

Future example, a heterogeneous machine with 1 s390x cpu and 1 ppc one.

What gates target_s390x()? Will we be able to use 'loadparm' on a PCI
device?

> 
>>
>>> +        error_setg(errp, "'loadparm' is only supported on s390x");
>>> +        return;
>>> +    }

