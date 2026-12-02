Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F99606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3RevdFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RiPP0k8o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrz8-0007Ec-II; Wed, 02 Dec 2026 16:35:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYryy-0007DO-MZ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:35:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYryx-0006Dd-0Z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:35:20 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGApU4132394
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=; b=Q3RevdFKUDrMrmzk
 OLL+1rypsZRZkKqPZrpIkuCt5JIDzkHbPya114cWk3ocnwvOyt1YpixZtm1LmBpa
 q3vb5yfAIwThQsWmSIR96cAsgbKhIzCeHsLQ3BfF4wC3hkdff1pCnJ5pKXc9kJVK
 Nn67n5I5IY3DfMGFjNPX7QDEd+0xhkKvE/ypUrxwkIwy2egrL7/ZDJc5nnj1fMZ9
 7KvzLpGImDyC1863+sH2EGedHepylxwhntBLlTutzO1CZdxX6Qgx0zZTU307UyP4
 J69hBHFmLvdHDs4KpuY9t6jJZ2+p/m7oYVr0ivSRKE2Y5JEZ1TvMHGjoOKQcKXjb
 RJUVrQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt8v92-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:35:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17584849eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247317; x=1796852117; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=;
 b=RiPP0k8ogEYswQ29gsH/XLKJa72IpEo0Y+/ZmVGavtc3kK9qCJhMbIMDW9uX3kVuKK
 Ch3SpoB+yj5PJkUWTPxuyDK6DXwEiGZ4g23+faXyDfkE2VYHU7bkCALxNAZ+ZXSzN6z4
 p/qcP/uVpei+h+NRHe4sVsYW9spFKRzu5Cgqu1qk3P0ltZstTrxk+7/S+3yFXyw+HHmR
 AvZk6qsX5xmCnDD+RueaAkcwnfWkNpUg+uHL4C8gXvseXjdzx8NccyUQngDKjoL0I+DA
 68cxODppScytpq0bA3oAqQ+p0XlTBxAldYKlqyrsjbAYlNzLFnPyO93invlj1PYWXNtb
 dDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247317; x=1796852117;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sMA8FDUQmp/uQo5w9p/r782lX8XytnolxiMd2ynIRCo=;
 b=15JFw31KYf0o7nkIuJfSGfkYdTYzaeY0PXyJxyySyvmi3BHKj8Z00lDFfL+34AAm+x
 lbjWt7WWDgx7b50KqECLh7Dtk/iy38TPF5FMsUVKgtOIu8odXodHHQCI/zykevUXMag9
 azFkpvOy7mFE5eNaClMnk3EqYqUw5hGlp87OQHMqAvn1mI+krl3N5CMCM2B2t7a0dliA
 QVLuU0jx0Rp5Df/yAXMF/8v6IQcY762Zl/f2X/y8DVOC0vPq94QCscD0H9fGL9sl6xXi
 SnnUMH2tlLEhR/Yd1QzbSkjVOv4NkvG5ABgId3rJf5zPSdBtLKoYj1kFz4CPHq5ImivN
 sUtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEF9Vo6uNJhnq1cAg1xMdhDQT3aOsqgBAm9vLnCTbUJ2zeJEl/jEzpXA6ymVk9XHHqmdpkdSOd4u0eu@nongnu.org
X-Gm-Message-State: APuU4Z8xxTz6tngKZck+sEx/xc/3PABTkyXXWPtEa/uf8Vpmo5uLI/h8
 qaq9EMBKQA/w80azpciUovUvZPYbGFA/jkTW3BTz9LyXe1LU7LlmJPRaVhfKxzk3JPEHHOhAVS3
 leLGnpkMnlUutcJ4J5gKB8JGYru4br/ARQJmgly6TTBjAZ9S5bH3vgC0Nzg==
X-Gm-Gg: AZFdTZcVqTHew3sr10XXkS3i87354rt/6jEBhW/F4cAAQa4QC5ri3Mi9ma9hyWgqqgM
 6k6+/abwDpLFrqzlJNlRheUWbmO9bHAKyw5La1ORn1u8jEWnuboPlN3dlMDZTzAHExv6YtTQZEA
 1n/cTbywIa3OBCNlZWwwmfyQv/2NDTcCIEcIV3Mn5OpcDtetTad6LfQnjE35drAA+nFeQhJYLYr
 SRCN2TXFCieN20lKQYBgKoS4Uf15pIQPPmuE9f8/6lfcMVY4QaGCb4AwPbt56YKMvC7O7FRDbXi
 t46wGbQcEqfk7UlPiv9W6MAFqdVnOn1BQ7JjQJF87wiDiKRo2KOEDueRkL5KXxLFGfgGQgQi/ib
 ppYwnU5e9qu/fOKx8nkKc+UVQxn376hgiIsppidK0zOn1w10gWrlIiXsVrdd2oEiBE4epZzWilc
 ehbAVo/qijSf0DG3bMKoHAqHf07iPF6MHKeJ0x2Rr+Yw==
X-Received: by 2002:a05:7301:d81b:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-386b844ed9fmr27871268eec.9.1796247316574; 
 Wed, 02 Dec 2026 13:35:16 -0800 (PST)
X-Received: by 2002:a05:7301:d81b:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-386b844ed9fmr27871247eec.9.1796247316053; 
 Wed, 02 Dec 2026 13:35:16 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm139478989eec.5.2026.12.02.13.35.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:35:15 -0800 (PST)
Message-ID: <e3f14a00-40a8-48e0-acd0-d865cf4d5cfa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:35:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: add SiFive S7-AD CPU profile
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "fea.wang@sifive.com" <fea.wang@sifive.com>,
 "frank.chang@sifive.com" <frank.chang@sifive.com>,
 "quic_gzancane@quicinc.com" <quic_gzancane@quicinc.com>,
 "jay.chang@sifive.com" <jay.chang@sifive.com>,
 "gzancane@qti.qualcomm.com" <gzancane@qti.qualcomm.com>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "brian.cain@oss.qualcomm.com" <brian.cain@oss.qualcomm.com>,
 "mburton@qti.qualcomm.com" <mburton@qti.qualcomm.com>,
 "jim.shu@sifive.com" <jim.shu@sifive.com>,
 "max.chou@sifive.com" <max.chou@sifive.com>
References: <20261127174640.406897-1-pierrick.bouvier@oss.qualcomm.com>
 <011f230320ee1458615f3d6a6ab40de8ef3b9125.camel@wdc.com>
 <5169f168-5c4c-4390-b5e4-16dc1987689b@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5169f168-5c4c-4390-b5e4-16dc1987689b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XM2QAIZqZx56HrkYECoJb6UuI77AmNbG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXwd5JllkU4NAt
 kd+J37c+uRuyrVSAZkZCYf/LQV4PR3zD6jr82WjXwsjcknhGk4ZKYRqDsv38sdzQLUIHSwvxny9
 Pv3FNBzp08We8jNVzI0rqRDomGrkOug=
X-Proofpoint-ORIG-GUID: XM2QAIZqZx56HrkYECoJb6UuI77AmNbG
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b108f15 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pFyQfRViAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8
 a=JF9118EUAAAA:8 a=DKfSK1zRuZvDVGoYXhwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX9eg1UBnQJAVG
 rbNh5Qj0Fmy6C0qzdmT4b0STUSmhi+qQv3je97fUYTfKtN/jYvy/3723eOxBxOhtpvq+pVrtz+6
 dYzB3ZJ7LotIDbzclzSqqqoaNbkw9suBFzO66DQP6MWkuiaYIy8fixPmVR2IEFCgZoh7SDQpYs6
 up+aC25GixyT0ucZw9tSuyXYpwd7KgOE95fUwjzoJ+4fSsVg15fh4fSehPV/DgTmKFB5NNH75TO
 6wFnRdMFHjddnOLY++FDtrnA7DNeKoGphdmkfskMlZxTxvrzxonYfJjnEPS5PEoIbIJYf+X5Qzg
 qpC3AxEFO9bizLyItijLMFyA7JbEykfvl+HRQwB5Ck1KdFWkw/BSgx8Ua4i1eXez3u+wATI4ftH
 Z2X85j4fAsOzHbiO1zCbPT8FP5kCJoiPL0ixyzR1x4fuM2had/NzyS9uhg9RHLo7ylwPUQxfI3D
 cQlJnAHTVvxMgjbprhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:44 AM, Daniel Henrique Barboza wrote:
> 
> 
> On 12/1/2026 1:54 AM, Alistair Francis wrote:
>> On Fri, 2026-11-27 at 10:46 -0700, Pierrick Bouvier wrote:
>>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>
>>> We are using this cpu internally at Qualcomm. After a conversation
>>> with
>>> SiFive folks, we publish this in case it might interest upstream.
>>>
>>
>> It looks like you are missing Gary's Signed-off-by
> 
> 
> And while we're at it might as well add a doc link in the commit msg
> too:
> 
> 
> https://www.sifive.com/cores/automotive-s7-ad
> 
> 
> Thanks,
> Daniel
> 
>>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>
>> Otherwise:
>>
>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>>
>> Alistair
>>
>>> ---
>>>   target/riscv/cpu-qom.h |  1 +
>>>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>>   2 files changed, 25 insertions(+)
>>>

Thanks to both of you.

I updated the commit message and added Gary's SoB.
https://lore.kernel.org/qemu-devel/20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com/T/#u

Regards,
Pierrick

