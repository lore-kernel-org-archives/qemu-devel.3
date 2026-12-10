Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4111606A335
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NUS5bHLn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V6PzovaJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgr3-0007he-Mk; Thu, 10 Dec 2026 11:18:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgr1-0007hL-L0
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:18:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgqz-00069I-OG
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:18:47 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BABrSkX4012874
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NUxU44GnzI1oqylfbww1B8RKHQUXrNTXH3BVgZ3z3pk=; b=NUS5bHLnpPYKT68r
 h3uUJ5M7bP4h135W3nBsXll7PiLv9ZbgC/ghjuvgmVWWcDiKouLEUduTdthoowas
 qZD8pfmup5In+CCdmvsty1qpKU66Yv7Y9OruB3SXG1B8dwI17517xYQTQ7rUsxfg
 uJhIshwfERr26bUSbUwFgJxO04hbzK8JWFhG9HzqsW6MqQ3Fbt32i7nvW4GlDNVw
 Buxx9OvD3RPM9QYgoR8ecC+tq9jGb9V4oJMjunJyksJ+SkMc7enWUdFdxVwlKqZy
 5S1bS9wHef8hxbrD1C7UNFZ7HT3u9pLhmCxbLR1alZsaqUSR5n5p8aAfYuv5+ljO
 LV75+g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeaeqw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:18:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-341eff9e381so4577965eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796919522; x=1797524322; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NUxU44GnzI1oqylfbww1B8RKHQUXrNTXH3BVgZ3z3pk=;
 b=V6PzovaJ0K7w4av7Hd9McLOoSQVQEGrZWt4ESH0NT8mZWBkTQL7cdHmx7yOKREI+wK
 aBFOS2MYgsbePWgq6OJ6RFlTWngDDOy2ZL5IbCYcRp/55k/Cq/vn2+QL9amim8seCDEc
 wHQK2qs2UjN8WSRfzNADjfKIWjN4xAKYahDU74Phq2/IIKMfpbKSTBjim/I6w1MjrleK
 cAu+ER4fwZWlGFJLuRjLu3dbMw5OrLfcGNOAT16YlF817DsJ9F42O3OzJZgAWOsr70BK
 hJ7bQyRwDqGP4KGUT8cdz04JBWZSjrnais2bssGYm4ZY2Ompn6bCa0eS1/+CarQb+rnp
 J10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919522; x=1797524322;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NUxU44GnzI1oqylfbww1B8RKHQUXrNTXH3BVgZ3z3pk=;
 b=H2YsLhSdoaakSdZ0ruyQyQmxrGHKtQ8+6pBg3SSz5LBiNgjL/DqV8SYO7GQ8C/M3AT
 VRvY090MBZ78S5cVcOrOdXd0yFSkmbfBEdhOQ5bShklpVx9dxXd5S/LmI8SKNLxWSxpK
 VdeKtoGpRdFusiOlA1gI1kMrkRWIa2Fg6p5efY7jRH6f2ZaPWBi5sruZvlKKFRnlHhFW
 JyNAo8I8UnmfYSRhZOiFGbpIj3HkY69pSbpYonfUGX5UdBkt7OuTfudc+Gg9nlaVoJK6
 2UxpCgaIBJ0rQo1LUGRCZaSyCtckixJ+2W+ayTvaud64WKSiEIw75cqwmRGSXjeydjnW
 m0cg==
X-Gm-Message-State: AB4q+uHmkGrrEmHZcd530V7nC+WlcN8q6tH51M2J+9ZVyN5P/Ij8ms7L
 qREGY8XPdmkzeHzmwLWsUeRNMpXkTnpJ4myVyT6uce59rwX3qMYLP4u9ejznJ0eX+QEylv/9ApD
 5UoSLWUOYEoo1RLdlgxG8RmISkdS54+iUYe6ujg4s+5V8EN8GfIDj+xK2ng==
X-Gm-Gg: AZFdTZcekywMo1ox055JV/jhe/VwJK5DUvNWjoc0ndC+OY6BtLaAZZecWa+cPoHniBj
 VJVePSRNr9983r6ehfUV93AdQgRMXvihf7CcpboqRSY6cbou7D9khf0hagb2wGVhOaMloCqB9US
 on9pcHP1kAku7pIaWvMTdRtCd1EDudtl6GJLRimW5bggDX4op6P/r43f+oOtMm8sMv2xNn+Pki5
 a7hqCBedVeKA0lptSodHG8gbYYhutHCKBJ9M7j9Xd7A1M9xyCx+t09yrX4aJnZyrgdb6fOMFxb6
 MbaVEAh+DrGWS4dxWhqvXhMs4xoZUSGxE2TirkDhQj80oFJxjaslGRcYkYdpkb0zXB1jtZZWrOH
 +HlS9+QkdYV2+7GLS1BOel5TWOn8rm06iudw0j3iNzrEIjgEzcgLb3Vm35nxbhNDAhgOrbPnJD+
 o1N0Qbn0Mi/WoH2xSStNGXR56sRdcqiZ05pzAM6tKgwSE=
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id
 5a478bee46e88-389bc373b67mr6143238eec.23.1796919521994; 
 Thu, 10 Dec 2026 08:18:41 -0800 (PST)
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id
 5a478bee46e88-389bc373b67mr6143214eec.23.1796919521482; 
 Thu, 10 Dec 2026 08:18:41 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becacae2sm41172708eec.3.2026.12.10.08.18.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 08:18:41 -0800 (PST)
Message-ID: <0ba21b3b-79c7-42a9-815f-b05d3471a752@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:18:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Offer of x86-64 compute for QEMU infrastructure (PetroSky)
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 admin <admin@petrosky.io>
Cc: qemu-devel@nongnu.org, Stefan Hajnoczi <stefanha@redhat.com>,
 Thomas Huth <th.huth+qemu@posteo.eu>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Helge Deller <deller@gmx.de>
References: <I0PP1XB11VU4.UKPTMOT4R0K13@mailcore-7985cfc6f6-87nzr>
 <87v751mi21.fsf@draig.linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87v751mi21.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ad0e2 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=MO8HHEiJAAAA:8 a=dzXgHYC7EQkHIiYkuyUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=zcsUOE-Y7QSSqGRduH8_:22
X-Proofpoint-ORIG-GUID: UWRvmYuiLGUSQhq97iZXy4STVfLdQbuy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX3shpjo/6emTt
 ABz5TRbVJTP3ZBMgebEyL19QhwDVNm6wE+TjEWhPFVBOCEPmt/su1jx2Vt6+mswv6U5HuvU/P+6
 RA07F++QTyc+1jkolHwMoBOksQz9He84BDjooCO2rzr/JYdRj2K+IzSouDPOstJVSJ7nZWjl9ic
 AzSh5+w/hd+eSR+Usq+cRUJzCPKGrhLPbBcu86jKWHslO01IfUvy9zEaSaHFEDzEmNxnsDkTVmJ
 teKbYVizs2Kw7iFVLl03rEjH5itXlC5OikuGjsntrqtjKC6Gq1ndf5hZcDIGj8UiXkY4KdvUUuv
 JUIFBCc2NvLL9jLWrWTaESCXqXtdBmi2ymJzLIUIIAx6fm5bvQuVAMnhvG+CkIpqtPnV6+aHCzl
 wB7NlKxwg0a3vo9T1jW6iiLFY67hDDIXhu2Yc6eLv8cpPRPYFWRekN4LOfDVQ8kmrTpJodUuEHb
 4IOm76+DzFoY2tIGBxQ==
X-Proofpoint-GUID: UWRvmYuiLGUSQhq97iZXy4STVfLdQbuy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXz6t3+O5qfgCD
 hrJ+J4KaAnI/P1cUKqUJpelSS0v7Mk9N6ftuFVHh4qM8IwZbufjUDTCMyP1QcVECUMnlerLaR0U
 JLRMP9+2oJGsLqaocSmuRu2Fbl4uv5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100064
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 4:33 AM, Alex Bennée wrote:
> admin <admin@petrosky.io> writes:
> 
>> Hello,
> 
> (Added a bunch of the testing people to the Cc)
> 
>> Your sponsors page says to write here. We are PetroSky, a VPS hosting provider running KVM on AMD EPYC servers, with data centres
>> in Paris and Montreal. We rely on QEMU/KVM every day and would like to
>> give something back.
> 
> It's always nice to hear from people using QEMU in production ;-)
> 
>> We can provide x86-64 virtual machines with root access, at no cost, for CI runners or other project infrastructure. Before proposing
>> sizes, we would like to ask what would actually help:
>>
>> Is there a need for more x86-64 capacity, or for something else (build hosts, test machines)?
>> If so, what sizes (cores, RAM, disk) and how many?
>> Who should we coordinate with?
> 
> We broadly have two types of CI runner in our project infrastructure.
> 
> The first is a kubernetes cluster of x86 runners that run the GitLab
> container images. Currently the cluster is hosted on AWS although having
> a second provider would be useful to have some diversity and avoid
> cliff-edges when it comes to renewal of the donated credits.
> 
> The second is a series of dedicated machines of various architectures
> that are custom runners (see .gitlab-ci.d/custom-runners.yml). These are
> commissioned with ansible and usually make the hypervisor available so
> KVM can be exercised. They also rely on someone volunteering to ensure
> that updates are applied and occasionally un-wedge the runners if they
> get stuck.
> 
> Given you supply AMD machines they could be useful because there are
> differences between the Intel and AMD KVM implementations as well as
> features like SEV which are currently not really exercised in the CI
> coverage.
> 
> Looking at your hosting you offer VPS setups. Do these expose nested KVM
> to guests or would you offer bare metal machines with access to KVM?
> 
> I also note you offer accelerated GPU services. This is probably another
> under tested area in QEMU so having some runners with GPU's to exercise
> virgl, vulkan and rutabaga would also close a gap in our CI.
> 
> I don't suppose you offer any other architectures or are you purely an
> x86 hosting service? We have gaps for non-Linux hosts (BSDs, Windows,
> MacOS) as well as the less common architectures. For example the ppc64
> runner is a VM so can exercise virtualisation at all.
> 
> Finally one problem we have faced with community hardware donations is
> the human sysadmin overhead. It would be really useful if you could
> provide a volunteer to work with us on getting the ansible scripts
> updated and tested and then keeping up with general system maintenance.
>

I recently volunteered to admin the AWS k8s cluster, and would be happy
to help for this also. As long as we use stateless runners (ephemeral,
and using containers), the sysadmin workload is not really a problem.

> 
>>
>> Thank you for QEMU.
>>
>> PetroSky
>> https://petrosky.io
> 

Regards,
Pierrick

