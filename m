Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6406D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVMZ/d3D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaXrf4KT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbCx-0000RR-Aa; Tue, 15 Dec 2026 17:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCr-0000Nd-N4
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCq-00006p-1b
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:13 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGsGJ2376158
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DxU3GveUXCjyT8xK3WBfBcGglI4WOc5I+a+DA32Zheo=; b=BVMZ/d3D6mBh6Exx
 rGMR28WsH9HKa3HmO5PWSoBsBLGqnrKK+3ZDtis5fQZ+ByKnMazjKATJqX3BuIRX
 /n5zdJfTGLapIi1/hK8RBJvIOndCDprC2BRm3BXWUul9zFtr5CRjDxqGvbgkeV5J
 OpBEoWNGtdi/fo8qBG4yIcIB9+o9CDSKixfSqd0+QHT+n3rOajdTAocAbzTnZ2XQ
 1GQ03TpDf7kpeq8B3uHC9nxq6/egUiOYS2Vo3739Pq4moO+6X8jlHMEyxUcpiCPW
 +XuQaGvd8vVAKANoKXvRJTaAHH/AcZglBPyO8otpsfJvY+0/Kp0lThjeflNrFfBy
 dIxDCw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0sjs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f02c63901aso5867675ad.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374470; x=1797979270; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DxU3GveUXCjyT8xK3WBfBcGglI4WOc5I+a+DA32Zheo=;
 b=HaXrf4KTlyz7CWt6M/pvIzRcaGrrWezT02jdK+bFSkRRChEWApo+9EkHNK+z4nBoKb
 IcTwA+BMHVvp0Mlh0DH9y5Om8HhbEs+JS+nTHBa4MDRlpqZbeBgRhlGJLHjI1LaFarms
 lmAQXAytO7h2QxvtlVgt+DJ5RGX3A3XK2PRVajqGWMOJwxnsBieWXKka5hyBCl09R+og
 6tkOqAB//YjM1o68puI1df5LWvmlI+fI9W5crx4n6uggT1XE7VeUFB2AAJ4/1CZULEEm
 N/X5Ip1Lh35B20ZqioWmthTViyrgIy/VaBcbNQ6jLObGPmhRmO2N9/UTxCU1W+iqSTsl
 QFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374470; x=1797979270;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DxU3GveUXCjyT8xK3WBfBcGglI4WOc5I+a+DA32Zheo=;
 b=xb+beV7vWx9oYDjF8CQDgYGM9/Ha/NqhvcSq0TBobcjZxm/YEU9sYMFkWQSYL6Mgt0
 W3bPYJXme7Nk9YDrG5dlVjugV8MVTuwJ7P8jVZA44nl2WHsgOtqn+irTIPJ8zRh/h9Ns
 gBZjdk1MuD+Gmc+jFeFPyrLrAuuKZkCSG2fMCm2r5KD4RgK9GF3VuZ4jQmaE5nTaWCCx
 nVH7sl9Fgh5W4/6CTfAw4ocLRm48suREMZoQzxx9wlGz2FEoQAoEy4Xe1S6t8FhmvL/h
 v3WqmnH/s/pgVKhNGZPFhIwYoRCMhmMq/Rx2GkkGWk9oSowfPqTmAH4AUXZfesLpfhe9
 YCkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrqlpZQb90ql5oHgitMEy4XjTV9Tix37T/YBXt02t0NcaLHtRTdY4ApeGd8URMB/Q1rp9r6+2AR95B@nongnu.org
X-Gm-Message-State: AB4q+uGR2IyFv51PZJUaYQnhiwjXfD/y5jSYEKXef4c2mz+iiztFuTZ4
 nszm3BzdW4VpcP8f+1SHH33bwMpAEW/y1hQivZeRmrIsClycERwLxDGvpeDLYX+9Kq+xiRpl3Y7
 lPlIKGmmGhCkSHRoGORTjXIpFMY9nn9kCHVtMRwnPO3mvk/uRpj4O5vERIA==
X-Gm-Gg: AZFdTZcs8lAu3yGkc01osfeMRYCFjTTrbM3UAdANG3eOaD810cBtGkrGqWFwCxSCsI/
 +vOdogN2TDcVEL1O+k9rCrDYe/1A8OK5hS5cVR3iwdelufTuFWse0ZbSj7Epob3Lz+h52c1c//h
 kw413FGMxOCBGkXtGKTm7gks841k2uoJqrUlIhaK9+zQexwFumhIRp6d49hqHDbe6epZRVLXmIS
 mtVxs+L1qMi9EJMOdfwRk+5paYZQZ47NcjPtl4Yorop7fN77UXhpwrVS205A7wVP3zVMepTBX2I
 A+QMh1d4p72wZaIBeW0bi4Vg0LGpufJPLfDDWMb9iS8lJKAJMzteQ7nMiLu7KNvn4aaeNEQmkTJ
 sxUoy72jMxqHDt9o6D+deppmtPI1zW73C/sV75nrP9nvpe8kfVG+vKJsUkqPUzgu2Ul0ZgpCuxX
 lNyRsZ0w76CVGebk9oYX5SZ4YqOef96F3RnZhZs5UCmnQ=
X-Received: by 2002:a17:902:ecc2:b0:2ed:e93:71af with SMTP id
 d9443c01a7336-2f52130b56bmr3139575ad.41.1797374469931; 
 Tue, 15 Dec 2026 14:41:09 -0800 (PST)
X-Received: by 2002:a17:902:ecc2:b0:2ed:e93:71af with SMTP id
 d9443c01a7336-2f52130b56bmr3139375ad.41.1797374469426; 
 Tue, 15 Dec 2026 14:41:09 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e488csm29333285ad.4.2026.12.15.14.41.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:41:09 -0800 (PST)
Message-ID: <2afaa53d-655b-4007-ad98-0002ff55d212@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:41:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 04/10] target/hexagon: implement PMU register
 access
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-5-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-5-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -ubeddLy4n6blJ8pLEjPalOAGse_k_c7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXw+vMY4ATklad
 RUaZPRx05LfK7j0wtcYKAkexe2AQNsx690TAaErtRdRF14XbNH4uQnZVXXi24Zdx1NVX2PqJb7R
 XpBkRrDQegQKfpbmDD4GsgfGJ/Yb8tMe7JilQiVlr+94qQdaxBivK1dxQT5RS+2Z8gltxY00YpF
 FRp/hTX8OpcRav6pxK3dHDdq/vputpEVZ2QXjZ4DMt2h8RIrz8v1R9ItZM60Pgpmb32ZNTncBxV
 wIm2FzCxAi174QFWkYu2W1keC/XoIL5fPr99Vg5E+fBiiXAKYOWSAjwCs5kUzaaiKDJALPqpjE0
 k5W/ZvEWlTY8uUehW3cQ5F7LYPRJoP4Fngb0dAKsn7Gu+1w/QGdJKfTXfXbAbVqZQG02MaUoGKx
 Qqvq7gCH1hf7RHjWeGINEfF9uiLVZQovhG9Y0LpoI/GQ2FaCmkaNuv5Cdq+XvCBXOdhJDO9YI9/
 IZJepOhcHBtYWHO5SHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX9Mc+2aGeYdxH
 u0wtptnwPk6+O39DhRfZsJoQTTzYH+7DvdMAMhx/Y5aHDKj8b1EtDRKE7spCiHJ2dcNyfo+rYm/
 MAWj7Fd+6TdOopKCweKqDBcrKlmDqhU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21c206 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=zntpoyIaEKSGuYMqwS4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: -ubeddLy4n6blJ8pLEjPalOAGse_k_c7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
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
> Implement guest and gdbstub reads and writes of the PMU counter, event
> configuration and thread-ID match registers, and guest-mode reads of the
> counter aliases.
> 
> A counter's value is the sum of its event's tally and a per-counter
> offset.  Writing a counter, or changing the event it watches, adjusts
> the offset so that the value is not disturbed by the change, as it is
> not on hardware.  Events that are not implemented are reported once,
> when a counter watching one is read, because an event takes two register
> writes to select and the first can briefly select another event.
> 
> No events are counted yet, so only PMU_NO_EVENT is implemented.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu_helper.h    |   3 +
>  target/hexagon/pmu.h           |  91 ++++++++++++++++
>  hw/hexagon/hexagon_globalreg.c |   8 --
>  target/hexagon/cpu.c           |  11 ++
>  target/hexagon/cpu_helper.c    | 193 ++++++++++++++++++++++++++++++++-
>  target/hexagon/gdbstub.c       |   6 +-
>  target/hexagon/op_helper.c     |   6 +
>  7 files changed, 307 insertions(+), 11 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

