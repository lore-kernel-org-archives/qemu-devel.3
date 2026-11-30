Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA5A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jugemzWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ev2ZNjst
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY85O-0001VO-Fw; Mon, 30 Nov 2026 15:34:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85N-0001Ts-1I
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85L-0005Vr-EW
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:52 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQY75487369
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=; b=jugemzWZygG/mavu
 QQ9eLjlLQQH/OiJONbga0l2kRq0p5WKByO40yy3f/Fw9iYZDvTWkerfwnrCGhS9K
 BWR3Lq4dcIru0ktxSXlOKinfPwjPnphXQfcQBePrqYiNMTPOMam6lNIg/wMj/m8J
 liGLLBDjHwBR3I7b1x1na+ytZ8tGr5x6ZziB4vRJD7wkKI9IZvxt1eqRS/Md4FAK
 fnk+6Fl67uYbi6NpSM58rqkY5FayPByUpug0IUl05NdkzSpORGIVCCJA/sBvmCAN
 jBhOgoF4ib2mEgIpCMdp7Kq3POXico3stYxJAjwVVdHveVrF95YWVrR+Ogucr7vz
 oUvd9A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyja2y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so10494134eec.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070889; x=1796675689; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=Ev2ZNjst/Ikb5ecyUak+SIIIpdArSJ1y9rjhPPEMON9fjJRfz28mt0eOjP6/N4uBfs
 l3IlP0PVzmKyKmXb+fLs/2Yxjk+Kwd9WhE++IqCfXRJQTkq8R8Tby1MW37iTkXNrkRCY
 8fPRInQgLgZTWoJO7WgJvt9yZQUIgp2NyMM4NCBHt/txNKKcdzvq9cau0heuoT72vnjk
 DDQS3C0v9GPoW82J6EIZZfkWpR4uUzJPHWDB8iBzeNEIh8hayfL6UsKvhbgPPebqiY9+
 gexEPRlz9jC5g6wzAvoAxL97tGNg9cwrGCsHHGx7JnPIho9jT6CWBZoMvCZ7nJJYsZB3
 +ukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070889; x=1796675689;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=nvyziY441kCAMLFkvocBom3tVmzxNRtATyFE4jAC6a7mdjKMo5I9KRU39ORpXKYnb4
 ZDvgUpDAAve70s9RZ6ilemQvA1EknFtAJPeGT4IUy8H4pHStZjf8HwIls40YQHq7mpXA
 vXswzWaUduDQlbQHJoMBA4km5pZswmEwlV7Yl/qIPy2GaHMsT8L1KsYqVv2RzGlvfWZE
 xr51JZw8VmyV/BB2lxA0o1biTf603qmyDBn40s2UYnJRaK0Z1PTCO2lVu4EV2I40erOn
 G4asA+H9DN36DI+kxszZXl9qk0yFQMmSS3aBGjmNfsZ5mclsBOPf6WWA5yxWfILZwoVb
 ooyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFzaGaL5akOqXN89x7D3C60vcg7uo+yUhtc25XYmuYJpcPlXeplluYSvAI/B7CtJIb1lYVni2yfpSZ3@nongnu.org
X-Gm-Message-State: APuU4Z/bd0HL34CljJEG3flLNVGs2i/BdbYv+5z6WMVR2mOpGW92N/6T
 D3nNsLId/xWFVHZt6HbBJbJ7rG4Ted7Lk08/VtYB4VWu+JPw3oeboaOBlszicWc/TWewND5bFns
 nLuQ/0hy/peFVpO5kQoB0gzUCX56s/rete0HUnWB9FwnAC4z6f4lGoJlMYw==
X-Gm-Gg: AZFdTZea3/yYF97Tp0nOe0QCWfe1xv16u21LWtsh9SqrQqqMb//Fvkv7F9+PqAYQb9u
 Mz7AlOt3DbKHDQDSSQcMMDiR2WusHACqxJcQ9/v/ZJ0rcZfFGdyZhlcDHiC3uJHq67EsieBtJAb
 Q5jGzoHL1EKoOUgvol2ddvaXHuxb+jzCTjZUMtZ4xvFjhL/gGdRvZOlq+gVJ6J7TWAPgiMfnwyU
 u6w8jLJ48QSHRxKGLuvBdmWuPgvXDfIePQfomkfMaHA/teI+NUXkkS7EuRmNGTECcqxDsoXIHlo
 tm+aEeU+y5cmS6/bkC+Hw/SRu79aWnEbsfro3CWTyTXrYaQ0aMZS42mlC4Y50ys3d/iaGYoLwmb
 OCiYhpVJyJXjnXuAYA9Yapn160j9bSjhHE+KL70JhTrMHFQZPEVSy2Ba8um8JNG24qM+JLzddVf
 NmK6wAFKJwf1qeonUNI29amJSLbUkAC6boZsRgx/tee70=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778816eec.22.1796070889494; 
 Mon, 30 Nov 2026 12:34:49 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778749eec.22.1796070888791; 
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Message-ID: <ff2a1a4e-2cfc-4552-94bc-6659d3ed0a2f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] meson: expose MESON_SOURCE_ROOT to scripts
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-2-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-2-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX7Rg+IQDZNrWe
 yTAUu5TJJrAEivSevOe2gqW/WyxngxZ/25EmHGjLLvA5TuE1PAXMpJaUkD7OP1il69FThLS39kk
 7QSX1JKGMjyWhJlN0HJ1cWioi3aTxN3Bt7FM3Bw3mjn13BMUfMc+Sa7QzmM7i5Uz0qB4IVM4PpT
 o5EPK2Put+rhRrDB1+a2FdGC74UHeI1PtGnMSwEWAjSfhuvBs3083tt9T1Lgqs9tTVmSoF+dwLn
 B2nnxdc4XTFcuBdSFPw8paEzFfRFbQ3GKCf/zICndTdnZAwJWM49dZ/+cE/iH5to3vcId+XH/NP
 d5J91dMAFFBaMHD7NQeq6In6bcLmdxb3RJBLiITpmMZOZHjX5ZvXquhTa1csByGxtkvfq4XCub2
 w8HA0Th9MGHpkYa3+yLu6UF5Kfa7eI63S/Kd4y4xDOtebFcsToS1PWCZu8goSs01sAGwU6SfQ4I
 RIoWEgWH+6SzKkKh/ag==
X-Proofpoint-ORIG-GUID: bniDS25O6B_mxa01YNNX8_zi3n5Ek-VA
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dddea cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=cI6YmQam_xyZuYowR48A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfXyx2hzXki6m9u
 qbPXmjfq5yT/JPlzm/cGcIUdNoDo0TOFAuSZmH7tZZNmFSDil8bJPGM938/kc9I4/RJ9MCpzZ7x
 QXPvwpDHEYKIWBbRHg2Xb6syz0rd8Yk=
X-Proofpoint-GUID: bniDS25O6B_mxa01YNNX8_zi3n5Ek-VA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300081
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> If we are mandating using the ./run wrapper when calling scripts we
> should also expose the source root to save scripts having to jump
> hoops to find it.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  meson.build | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

