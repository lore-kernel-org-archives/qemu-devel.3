Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCDC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dUPMiyBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9AW7DC7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbCv-0000O1-FX; Tue, 15 Dec 2026 17:41:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCc-0000KI-IW
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCY-0007DY-Q4
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:40:57 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGP203683767
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:40:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TyPRzoSJ8LFSgftWCcV+92qOE25fDp4axf2WDs/+Z9Q=; b=dUPMiyBjPlSizNv0
 T/T2EWfdha5FbYmnpn1CegbhMnRVsT5d8HIbwQgTOST8lvAK2XXHM5gXEhXYJq9A
 K/Bbx1tILisWAX8j+OfOgYhDKl+bgYdTISzoWyrTsh4Dl1TEwdiuMiFvlMO9i7Kg
 y7IpG263Jz5Lfi4pyV0DEpdy2U/yfb+auGXIOstBxzPiMF9Swvlt8F6i+ZemO6GY
 S3af0wx/RI4jzRZmoarN3uhLKS+86OpWH9BJWZ5Kuxojbl2iKwUpCl79fkkV4UBv
 UMcjYNfvpFWvBCQFrd67WEV1xmUk8hZDDWgiMNX7gpwT3TbCBQ73qIoH/tHZ633D
 DC5jDA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58ma2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:40:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso1473143a91.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374448; x=1797979248; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TyPRzoSJ8LFSgftWCcV+92qOE25fDp4axf2WDs/+Z9Q=;
 b=U9AW7DC754ocjAhwBTFTvKz280SYwXSKFzgLtiK14vMjhYJXMFNbn7ieFutNqBq8tH
 gW0rPdANG7mhrgKac5JHGkSo8UBErb5lz7lAoop+dz7ftCImcRmyDppPHW2//uKQqiT1
 LP1MwHdm9xOoQei9WasRzaqp0cCIUueyajAbWe1xOZ1wY1aeaOToroh2YZHBMnquwY39
 x4Qpw0i628xSQKoFalyGxoiTWkWpo+cOkO4h4RDOEe/VOG3W7/9vS9vLx782K2CWv+ZK
 BhFh2DSXBkTc+UXOg+IwLk09BKgP+ycrpg2u3qA6UYNF0W4+fDXxZE0Aj/tzrTyzcub3
 lUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374448; x=1797979248;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TyPRzoSJ8LFSgftWCcV+92qOE25fDp4axf2WDs/+Z9Q=;
 b=GqmRBMr8+VC0Nca8LONIdjFgyZc3Z843ugL6H+2xbTj+I2ubCJIg7bENwtGqtnHeJ6
 6ETr9QGUBR1/fTowGcVco5WK8rCY4m/ZKokHj8PNB7geFbrlUC8scTy5oRJkBmxI9fJP
 dbfID5IwOPM+APnsVGnva9+iP9LyNwj6nOgSBCCaH3DDsZwr2NB3qNZUx6NSI7HvEPQ5
 EZ31HItEWfGF5u+PwJxbp6d8dfOTsNO8ZSgqgFfpbmiox5+t8zX6yw0HjobpobtjM18A
 tLjI7LoMueK3mAezl1S/9j/4NsGTnz8VSGpLgtNeARfYojtNNKRNn1Pkh1sLEl0zQEwF
 7X3A==
X-Forwarded-Encrypted: i=1;
 AL+hErGOQO9kUENpVcYZrDDI4S7LK0JQEO5pe8dYA0ojQ/MfQpU4mmjoNrH9Ab6mQxPFmQJOypQa+NbAyStI@nongnu.org
X-Gm-Message-State: AB4q+uE5EYPwczrZAXk9tVZAXbAa1PNmx7RUdsla28ITSN7YmCcm1E1q
 24gwbg6OCK6oU4OUmRyNHowRyEer9IwdTfm4SefQjj3OGVvrabTu9qPEC4kEftWYBAhXq1NRls1
 QPqzksGKRTWaoL93INk3gelK7o4AS5608UTnkjnV+Sj6lka7F2oUtTqpRKw==
X-Gm-Gg: AZFdTZcQ1pwZyvdIsKrzYlAPQLJRP805E8RwEBtIhEvlgh9vd+wTQN7NxKQwd+hJCvJ
 kfor1Ca0r/zJogazQpRUMAJ+jIxSfz4bJCSDxooRdkrM8i0Dg6122IdGiNBvses87MjyjkW5WTT
 aoHKBiEx7r/bspYgGpUaD875Zc3vK/4kgFipBaKNIeyxQoVnIN59KV1MVV7VnNuzEBVG7jRnNix
 EFYsVBigxLwa03UUDL9/ikbU87J25LI7veQX4fV3Iq+ixGq+HGGBxcdyVglYHNxKSvQb+CQptrs
 MyrpZB946+1RQhluYLyPGCTw9YvSUWYtUMbJ3Qe8DH81dpXAxYHnF6Fkwk2kV/sh7OuDReWu4h4
 GkIJM9U5bjRV4C5kzXmqp2qPqIUqgfDrieYS5CJlmmNakHrfryRPq5DgjZO2fydPKU/dQoYL6EY
 4074+NWbIdSesqPVZuDSey7gbYVjCtBWJbCTj0oa7nFhg=
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id
 98e67ed59e1d1-3b94c93bdc7mr67801a91.26.1797374447687; 
 Tue, 15 Dec 2026 14:40:47 -0800 (PST)
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id
 98e67ed59e1d1-3b94c93bdc7mr67788a91.26.1797374447175; 
 Tue, 15 Dec 2026 14:40:47 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef7e7sm6412456a91.13.2026.12.15.14.40.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:40:46 -0800 (PST)
Message-ID: <2454d364-659f-4521-9999-16efdd4bd9a6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 03/10] hw/hexagon: add PMU device
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-4-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-4-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX+R5ibLMocScf
 66nOd1PkCET5XxGPpjZVMej/WPs60gd+xb+uZ5bDXyxT7ZJdOtUqUNEzJbfr2sKUkpncjUrrMGv
 l0TlfUj9DcA5JqRlZsu3Qh72bgC4Kig=
X-Proofpoint-GUID: G39M0E4dJfV7PIwUg91kiWxaTAi3VssZ
X-Proofpoint-ORIG-GUID: G39M0E4dJfV7PIwUg91kiWxaTAi3VssZ
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c1f0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Z9e8E1gIBNKoFLPH2iwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3Xf0WIHguIWR
 xJA0INEEAsxSBmMCc29H010e8T23gS4w8hWwyts7tr/kol0CbzpqX73wKJZ/Q/b1HEwjzc3umaE
 CDd2nIbKxO0oHA2eqIHaBxaDlq2/RLQ4cu5Ee6g9OdNIOVIBilZKkX691ffeRf7/Za7HKb9JJL1
 +GbaWxwgtbI4rbMjZW8+jEDFUu95A4KJB1MAADkzHlS+bFTHQ5jfLvw/k4k6M+SOBx1NMGrELKs
 WLJultwXjU1EZfWNWDIoFZHD4KG/yvfWTPqEoCgwpULc3se2Pq4r4W94I9QXrFxnBCZRQ5PU7Ve
 PMsgm6vEWJhLYvGi17WfvyjYfC5r5EXH7d5D/dOrfEVxUqsEp/1nhyZpEh3T0gIJtjKjfAG7fVq
 1Pyszrv5l1ypzMSif262SVRT0XX7WatvhZ6VRye5XRnqjxRfLXoq+E+XGrAOWBad+XcxTzRIeCB
 WFhFZAk4swj7FkKo1Fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 8:09 AM, Brian Cain wrote:
> Add the "hexagon-pmu" device, which holds the PMU state that is shared
> by all of the threads: which event each counter watches, the offset that
> rebases each counter, and the thread mode and thread-ID match settings.
> Link every CPU to it, and create it with the other subsystem devices.
> 
> The accessors are not used yet; the registers that reach them follow.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  include/hw/hexagon/hexagon.h     |   1 +
>  include/hw/hexagon/hexagon_pmu.h |  51 ++++++++++++++
>  target/hexagon/cpu.h             |   2 +
>  target/hexagon/pmu.h             |  16 +++++
>  hw/hexagon/hex-subsys.c          |  14 ++++
>  hw/hexagon/hexagon_pmu.c         | 113 +++++++++++++++++++++++++++++++
>  target/hexagon/cpu.c             |   3 +
>  hw/hexagon/meson.build           |   1 +
>  8 files changed, 201 insertions(+)
>  create mode 100644 include/hw/hexagon/hexagon_pmu.h
>  create mode 100644 target/hexagon/pmu.h
>  create mode 100644 hw/hexagon/hexagon_pmu.c
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

