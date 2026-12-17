Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830BE606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpG61VRE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnPXim46
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sJ-0002kU-6t; Wed, 16 Dec 2026 21:05:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sA-0002g1-3U
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s6-000879-91
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:33 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNtqgc1747202
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RuPJx0bvI1B7rvTlYNZTWy+GYRruBbG9JULDN1LyUt8=; b=mpG61VREUw2W5dlv
 2OItozoeLASpsfLrrrFU/O0vtQufsUnMCcCum2chM4fJ1bXX/FULtpe3xzL6dm+n
 rE17VP+E1E8RnYMwupJ90h8VNKAkFPsA3YyI2o9shDS/Ex4BP5DjAXD1TCyUS/Wk
 gWxqItsxT3TNUbrl+UpNfvqFQULclwL6cUoD/SVJEnvnZlseYw9m7z++TNop6vRf
 ey/gFO6GJkv7bvHKg4jwk2tnwh2DO1ffHaEhMxTUQ/MbgJpHj+ovGuuzwjh+ccBi
 UdRKJ4uP01XoSZYAYXb2768NwHp1G5aPt/Sy1HCtMMEOH6o3cEpPQf5KX8znP7Lm
 cGIamw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsug6j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386c3309469so337626eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473127; x=1798077927; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RuPJx0bvI1B7rvTlYNZTWy+GYRruBbG9JULDN1LyUt8=;
 b=OnPXim46JCijGMBJ/43w3XJsWx5jXz+ano0mZKxMAvhJFXn4GRs6siLAU4H46INmv7
 0JdV35iGo6ZxPIPd83gq1ByeKJreMLmhUE6OuMCu/pce+B6o8BfaPEbvXCYu8qI3s6Qi
 1nP4F2/x8Y0AGFnZ76Z8Mg/TgCKpaO2WHmOOglnfN3QrpQ54Ye6fTqpU2oO7asBf6bgG
 hHP8GrBuhVB2HFhQio8Uso/4pNMzNeOpyNMvMq17DMdPrMlmKvIq8XEFXhxQ1QR1g6hT
 GndxnpsLz5f0vI8j4p/HcdLn2RCdflTJHdtlN5xJJwfAZgaomHp+PPMUBf1aOS/2oPQa
 YsUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473127; x=1798077927;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RuPJx0bvI1B7rvTlYNZTWy+GYRruBbG9JULDN1LyUt8=;
 b=F4NMGLw4IMN9Qmy6xfvdjVPGiuih3NF8CVJCR9yKEOzsKCLnEQcMuSli7n2UFUbesS
 l0cO03oDRfiG6CoY2N2Ti1yrUUM3lqEBRYBWIna2UwIo/VQMD7UVcR+mzOkgriJJjz7j
 ZsNruIW/AJVI3x0BH+VlJ811mZLLKQA2xPLtUFcn6WYOWqHUouuEPhAQeCa6R7xr71Rv
 oJweIJ/u9hkoUo5jwYCtSWMBMuRFyAxlylLZN5Cz1di4imBBA0O9Qv0OjK7MkqRREC+7
 9CDjtVItezH22FbAh00WvjDvXrtICZi8pb1BPlbALgNsDxtbIdKMw+Y4oCxz9yksDyM8
 ywkQ==
X-Gm-Message-State: AB4q+uHRmM9GAgKssmfrzwCCyA4ONe0/JtpAzYrn+S9ji5GqAq4PxbZY
 o/fKon2Vq/epdK5bTCKXWLIJCbTaXYFH6/68jnM+YFNIeRhyIJS3XdBjVOHuJW8w6tSGNgRTob9
 IigIdYAYKCL/z8k0S65hFLzied43EPKst6GIbKQr8+SJsUDA4CqSc4fLiHESKPweVLw==
X-Gm-Gg: AZFdTZdnhhpcVoIhBwxSK8iHgGBykIjDf/bMAOeBAlYIBItP0s62o31zEijPKaNHQ79
 4JuDOF8trEC+jEGPZ6s3I/j/iGBY4wJAIqyozgYn60no/r6QD2gtJi//o/YUqMpXISPBVDVKg60
 STezy5zq9X25lqrbAJEf1PydJnkLQpSwF5DvWVycc39OXfvflquInUWkPd+p7C/xTw6O3g+ctn5
 2jyK6PAcni3iUA75eR1gTVeM0ounXgJ9ZBHB75WJLF7B9prSfimtaBEbqLQkSzTLzqWCjxNdaDf
 0if3G445XNqma0qZJSWqqOk3aD/njpuSub1hIMiBQ3TIytEgxPNso8ojoej0iRLBDYRGv1Kw3RW
 REpGexPcVQy+khf6lcnf1Alycj4xNMlCsyEaQfTAlsItVfRC6I5FaSv8sAgE0ZzRP08uT+pHPYF
 Y7QU9Em6FvSEL80fa67ieE0ONQpXhTNF9s
X-Received: by 2002:a05:7300:1887:b0:386:b894:f6dc with SMTP id
 5a478bee46e88-38a7221d449mr300818eec.2.1797473127241; 
 Wed, 16 Dec 2026 18:05:27 -0800 (PST)
X-Received: by 2002:a05:7300:1887:b0:386:b894:f6dc with SMTP id
 5a478bee46e88-38a7221d449mr300797eec.2.1797473126710; 
 Wed, 16 Dec 2026 18:05:26 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:25 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 08/35] target/hexagon: pass hvx_fp_status to HVX int-to-hf
 conversions
Date: Wed, 16 Dec 2026 18:04:36 -0800
Message-Id: <20261217020503.579134-9-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b234368 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=Ikghh_HcAzlsRJx9MS0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: qRb3w05qnpt-JIYHHVt7n6IM25kt9gQC
X-Proofpoint-ORIG-GUID: qRb3w05qnpt-JIYHHVt7n6IM25kt9gQC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX3lYCMtZLjMn0
 ng30MUTU6bCGBJ5teK3L3Q7WvjWbzgmdLJUVLo0gA9Rgm38awe+JOzePQNkT4hEcvdOI2LR2hBe
 dmjjo8i1VTMKX/yZaGUKaavQzIm4APt8N2ENFLFLYXZ5HhC6JdFiaVN+Lu4tzN1Xercg/DJveND
 yiWDdx6WWE3KhNTUKc2Y1kojdk62mVXgEjn5BQUDu1cLXcjDLa6qxdSTT4+/T9NK6JYcJgNw+yY
 wtk/mxFgZ7TMN1n8BYWjPjtDls0GqPXC5kh+CQVBt3Yy9wrriqMd07a5vbt8aOB3LkmMEF3C0fT
 DEjcpjMONnZzfaE6zqXHc40uJsNhdbvUCr7WYDxoCe8O5mdZaq/a5rSopN1nlDleEAOcdO8ud20
 Uf0wj7t/L43Vi8YnnFntsCFeQIlAndfYEJCQDmWkQ8bv+5RRlBluwnpzx7WXhRzJfM90KoPb2OH
 6gORbS3UQ5iN3/k90HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX5vB3FZn9W+ma
 IZQblqOgKQApkPmC4sS9elk8E2ehzYprAtCkyKgdp5UdPTTB7p7df61oSJRBgOdWi+enuLWFryf
 Iugia9ecnhua1sALeLlltzQP7FaTMio=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170007
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VjZfdmN2dF9oZl97dWIsYix1aCxofSBwYXNzZWQgYSByb3VuZGluZyBtb2RlIHdoZXJlClt1XWlu
dDY0X3RvX2Zsb2F0MTZfc2NhbGJuKCkgdGFrZXMgYSBzY2FsZSBhbmQgYSBmbG9hdF9zdGF0dXMs
IHNvIGEgTlVMTApmbG9hdF9zdGF0dXMgd2FzIGRlcmVmZXJlbmNlZC4gIFBhc3MgJmVudi0+aHZ4
X2ZwX3N0YXR1cyBsaWtlIHRoZSBvdGhlcgpIVlggSUVFRSBjb252ZXJzaW9ucy4KCkFkZCB0ZXN0
cyBmb3IgdGhlc2UgZm91ciBpbnN0cnVjdGlvbnMuCgpGaXhlczogMDExYjI1MTJmOTU1ICgidGFy
Z2V0L2hleGFnb246IGFkZCB2NjggSFZYIElFRUUgZmxvYXQgY29udmVyc2lvbiBpbnNucyIpCkNj
OiBxZW11LXN0YWJsZUBub25nbnUub3JnClJldmlld2VkLWJ5OiBQaWVycmljayBCb3V2aWVyIDxw
aWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENh
aW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiB0ZXN0cy90Y2cvaGV4YWdvbi9m
cF9odnhfY3Z0LmMgICAgICAgICB8IDQ3ICsrKysrKysrKysrKysrKysrKysrKysrKysrCiB0YXJn
ZXQvaGV4YWdvbi9pbXBvcnRlZC9tbXZlYy9leHQuaWRlZiB8IDIwICsrKysrLS0tLS0tCiAyIGZp
bGVzIGNoYW5nZWQsIDU3IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL3Rlc3RzL3RjZy9oZXhhZ29uL2ZwX2h2eF9jdnQuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL2Zw
X2h2eF9jdnQuYwppbmRleCA3MTk2YmM5YTMzZC4uY2E4MmQwNmFiNjggMTAwNjQ0Ci0tLSBhL3Rl
c3RzL3RjZy9oZXhhZ29uL2ZwX2h2eF9jdnQuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9mcF9o
dnhfY3Z0LmMKQEAgLTQwLDYgKzQwLDQ5IEBAIGludCBlcnI7CiAgICAgICAgIGNoZWNrX291dHB1
dF8jI1RPKF9fTElORV9fLCAxKTsgXAogICAgIH0KIAorREVGX1RFU1RfQ1ZUKGhmLCB1aCwgeyBc
CisgICAgVEVTVF9FWFAoaGYsIHVoLCAwLCBIRl96ZXJvKTsgXAorICAgIFRFU1RfRVhQKGhmLCB1
aCwgMSwgSEZfb25lKTsgXAorICAgIFRFU1RfRVhQKGhmLCB1aCwgMiwgSEZfdHdvKTsgXAorICAg
IFRFU1RfRVhQKGhmLCB1aCwgMjA0OSwgcmF3X2hmKChfRmxvYXQxNikyMDQ4KSk7IC8qIHJvdW5k
cyBET1dOICovIFwKKyAgICBURVNUX0VYUChoZiwgdWgsIDIwNTEsIHJhd19oZigoX0Zsb2F0MTYp
MjA1MikpOyAvKiByb3VuZHMgVVAgKi8gXAorICAgIFRFU1RfRVhQKGhmLCB1aCwgVUlOVDE2X01B
WCwgSEZfSU5GKTsgLyogb3ZlcmZsb3dzICovIFwKK30pCisKK0RFRl9URVNUX0NWVChoZiwgaCwg
eyBcCisgICAgVEVTVF9FWFAoaGYsIGgsIDAsIEhGX3plcm8pOyBcCisgICAgVEVTVF9FWFAoaGYs
IGgsIDEsIEhGX29uZSk7IFwKKyAgICBURVNUX0VYUChoZiwgaCwgLTIsIEhGX25lZ190d28pOyBc
CisgICAgVEVTVF9FWFAoaGYsIGgsIDIwNDksIHJhd19oZigoX0Zsb2F0MTYpMjA0OCkpOyAvKiBy
b3VuZHMgRE9XTiAqLyBcCisgICAgVEVTVF9FWFAoaGYsIGgsIDIwNTEsIHJhd19oZigoX0Zsb2F0
MTYpMjA1MikpOyAvKiByb3VuZHMgVVAgKi8gXAorICAgIFRFU1RfRVhQKGhmLCBoLCBJTlQxNl9N
SU4sIHJhd19oZigoX0Zsb2F0MTYpSU5UMTZfTUlOKSk7IFwKK30pCisKKy8qCisgKiBUaGUgd2lk
ZW5pbmcgY29udmVyc2lvbnMgZnJvbSBieXRlcyBwcm9kdWNlIGEgdmVjdG9yIHBhaXI6CisgKiAg
ICBWZGQudlswXS5oZlsyKmldICAgPSBPUChWdS5GUk9NWzQqaV0pOworICogICAgVmRkLnZbMF0u
aGZbMippKzFdID0gT1AoVnUuRlJPTVs0KmkrMV0pOworICogICAgVmRkLnZbMV0uaGZbMippXSAg
ID0gT1AoVnUuRlJPTVs0KmkrMl0pOworICogICAgVmRkLnZbMV0uaGZbMippKzFdID0gT1AoVnUu
RlJPTVs0KmkrM10pOworICovCisjZGVmaW5lIERFRl9URVNUX0NWVF9XSURFTihGUk9NLCBNVUws
IEFERCkgXAorICAgIHN0YXRpYyB2b2lkIHRlc3RfdmN2dF9oZl8jI0ZST00odm9pZCkgXAorICAg
IHsgXAorICAgICAgICBIVlhfVmVjdG9yUGFpciAqaHZ4X291dHB1dCA9IChIVlhfVmVjdG9yUGFp
ciAqKSZvdXRwdXRbMF07IFwKKyAgICAgICAgSFZYX1ZlY3RvciBidWZmZXI7IFwKKyAgICAgICAg
bWVtc2V0KGV4cGVjdCwgMCwgc2l6ZW9mKGV4cGVjdCkpOyBcCisgICAgICAgIGZvciAoaW50IGkg
PSAwOyBpIDwgTUFYX1ZFQ19TSVpFX0JZVEVTOyBpKyspIHsgXAorICAgICAgICAgICAgKChNTVZl
Y3RvciAqKSZidWZmZXIpLT5GUk9NW2ldID0gaSAqIE1VTCArIEFERDsgXAorICAgICAgICAgICAg
ZXhwZWN0WyhpICUgNCkgLyAyXS5oZlsyICogKGkgLyA0KSArIChpICUgMildID0gXAorICAgICAg
ICAgICAgICAgIHJhd19oZigoX0Zsb2F0MTYpKCgoTU1WZWN0b3IgKikmYnVmZmVyKS0+RlJPTVtp
XSkpOyBcCisgICAgICAgIH0gXAorICAgICAgICAqaHZ4X291dHB1dCA9IFE2X1doZl92Y3Z0X1Yj
I0ZST00oYnVmZmVyKTsgXAorICAgICAgICBjaGVja19vdXRwdXRfaGYoX19MSU5FX18sIDIpOyBc
CisgICAgfQorCitERUZfVEVTVF9DVlRfV0lERU4odWIsIDMsIDEpCitERUZfVEVTVF9DVlRfV0lE
RU4oYiwgNSwgNykKKwogREVGX1RFU1RfQ1ZUKHVoLCBoZiwgeyBcCiAgICAgVEVTVF9FWFAodWgs
IGhmLCBIRl9RTmFOLCBVSU5UMTZfTUFYKTsgXAogICAgIFRFU1RfRVhQKHVoLCBoZiwgSEZfU05h
TiwgVUlOVDE2X01BWCk7IFwKQEAgLTIwNCw2ICsyNDcsMTAgQEAgc3RhdGljIHZvaWQgdGVzdF92
Y29udl9iZl9zZih2b2lkKQogCiBpbnQgbWFpbih2b2lkKQogeworICAgIHRlc3RfdmN2dF9oZl91
aCgpOworICAgIHRlc3RfdmN2dF9oZl9oKCk7CisgICAgdGVzdF92Y3Z0X2hmX3ViKCk7CisgICAg
dGVzdF92Y3Z0X2hmX2IoKTsKICAgICB0ZXN0X3ZjdnRfdWhfaGYoKTsKICAgICB0ZXN0X3ZjdnRf
aF9oZigpOwogICAgIHRlc3RfdmN2dF91Yl9oZigpOwpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFn
b24vaW1wb3J0ZWQvbW12ZWMvZXh0LmlkZWYgYi90YXJnZXQvaGV4YWdvbi9pbXBvcnRlZC9tbXZl
Yy9leHQuaWRlZgppbmRleCBhYTc0ZjRmNDIzYS4uZTVjNGM3MDM4MTYgMTAwNjQ0Ci0tLSBhL3Rh
cmdldC9oZXhhZ29uL2ltcG9ydGVkL21tdmVjL2V4dC5pZGVmCisrKyBiL3RhcmdldC9oZXhhZ29u
L2ltcG9ydGVkL21tdmVjL2V4dC5pZGVmCkBAIC0zMDk3LDE3ICszMDk3LDE3IEBAIEVYVElOU04o
VjZfIyNUQUcsIFNZTlRBWCwgXAogCiBJVEVSQVRPUl9JTlNOX0lFRUVfRlBfRE9VQkxFXzE2KDMy
LCAgdmN2dF9oZl91YiwgIlZkZDMyLmhmPXZjdnQoVnUzMi51YikiLAogICAgICJWZWN0b3IgSUVF
RSBjdnQgZnJvbSBpbnQ6IHViIHdpZGVuIHRvIGhmIiwKLSAgICBWZGRWLnZbMF0uaGZbMippXSAg
ID0gdWludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi51Yls0KmldLCBmbG9hdF9yb3VuZF9uZWFy
ZXN0X2V2ZW4sIDApOwotICAgIFZkZFYudlswXS5oZlsyKmkrMV0gPSB1aW50NjRfdG9fZmxvYXQx
Nl9zY2FsYm4oVnVWLnViWzQqaSsxXSwgZmxvYXRfcm91bmRfbmVhcmVzdF9ldmVuLCAwKTsKLSAg
ICBWZGRWLnZbMV0uaGZbMippXSAgID0gdWludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi51Yls0
KmkrMl0sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCk7Ci0gICAgVmRkVi52WzFdLmhmWzIq
aSsxXSA9IHVpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYudWJbNCppKzNdLCBmbG9hdF9yb3Vu
ZF9uZWFyZXN0X2V2ZW4sIDApKQorICAgIFZkZFYudlswXS5oZlsyKmldICAgPSB1aW50NjRfdG9f
ZmxvYXQxNl9zY2FsYm4oVnVWLnViWzQqaV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpOworICAg
IFZkZFYudlswXS5oZlsyKmkrMV0gPSB1aW50NjRfdG9fZmxvYXQxNl9zY2FsYm4oVnVWLnViWzQq
aSsxXSwgMCwgJmVudi0+aHZ4X2ZwX3N0YXR1cyk7CisgICAgVmRkVi52WzFdLmhmWzIqaV0gICA9
IHVpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYudWJbNCppKzJdLCAwLCAmZW52LT5odnhfZnBf
c3RhdHVzKTsKKyAgICBWZGRWLnZbMV0uaGZbMippKzFdID0gdWludDY0X3RvX2Zsb2F0MTZfc2Nh
bGJuKFZ1Vi51Yls0KmkrM10sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogCiBJVEVSQVRPUl9J
TlNOX0lFRUVfRlBfRE9VQkxFXzE2KDMyLCAgdmN2dF9oZl9iLCAgIlZkZDMyLmhmPXZjdnQoVnUz
Mi5iKSIsCiAgICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogYiB3aWRlbiB0byBoZiIsCi0g
ICAgVmRkVi52WzBdLmhmWzIqaV0gICA9IGludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQq
aV0sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCk7Ci0gICAgVmRkVi52WzBdLmhmWzIqaSsx
XSA9IGludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQqaSsxXSwgZmxvYXRfcm91bmRfbmVh
cmVzdF9ldmVuLCAwKTsKLSAgICBWZGRWLnZbMV0uaGZbMippXSAgID0gaW50NjRfdG9fZmxvYXQx
Nl9zY2FsYm4oVnVWLmJbNCppKzJdLCBmbG9hdF9yb3VuZF9uZWFyZXN0X2V2ZW4sIDApOwotICAg
IFZkZFYudlsxXS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYuYls0Kmkr
M10sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCkpCisgICAgVmRkVi52WzBdLmhmWzIqaV0g
ICA9IGludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQqaV0sIDAsICZlbnYtPmh2eF9mcF9z
dGF0dXMpOworICAgIFZkZFYudlswXS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxi
bihWdVYuYls0KmkrMV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpOworICAgIFZkZFYudlsxXS5o
ZlsyKmldICAgPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYuYls0KmkrMl0sIDAsICZlbnYt
Pmh2eF9mcF9zdGF0dXMpOworICAgIFZkZFYudlsxXS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9h
dDE2X3NjYWxibihWdVYuYls0KmkrM10sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogCiAvKgog
ICogVGhlIHZjdnQyIHZhcmlhbnRzIGRpZmZlciBmcm9tIHZjdnQgb25seSBpbiB3aGljaCBzb3Vy
Y2UgZWxlbWVudHMgbGFuZCBpbgpAQCAtMzEzNSwxMCArMzEzNSwxMCBAQCBJVEVSQVRPUl9JTlNO
X0lFRUVfRlBfRE9VQkxFXzMyKDMyLCB2Y3Z0X3NmX2hmLCAiVmRkMzIuc2Y9dmN2dChWdTMyLmhm
KSIsCiAKIElURVJBVE9SX0lOU05fSUVFRV9GUF8xNigxNiwgICAgdmN2dF9oZl91aCwgIlZkMzIu
aGY9dmN2dChWdTMyLnVoKSIsCiAgICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogdWggdG8g
aGYiLAotICAgIFZkVi5oZltpXSA9IHVpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYudWhbaV0s
IGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCkpCisgICAgVmRWLmhmW2ldID0gdWludDY0X3Rv
X2Zsb2F0MTZfc2NhbGJuKFZ1Vi51aFtpXSwgMCwgJmVudi0+aHZ4X2ZwX3N0YXR1cykpCiBJVEVS
QVRPUl9JTlNOX0lFRUVfRlBfMTYoMTYsICAgIHZjdnRfaGZfaCwgICJWZDMyLmhmPXZjdnQoVnUz
Mi5oKSIsCiAgICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogaCB0byBoZiIsCi0gICAgVmRW
LmhmW2ldID0gaW50NjRfdG9fZmxvYXQxNl9zY2FsYm4oVnVWLmhbaV0sIGZsb2F0X3JvdW5kX25l
YXJlc3RfZXZlbiwgMCkpCisgICAgVmRWLmhmW2ldID0gaW50NjRfdG9fZmxvYXQxNl9zY2FsYm4o
VnVWLmhbaV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogSVRFUkFUT1JfSU5TTl9JRUVFX0ZQ
XzE2XzMyKDE2LCB2Y3Z0X3VoX2hmLCAiVmQzMi51aD12Y3Z0KFZ1MzIuaGYpIiwKICAgICAiVmVj
dG9yIElFRUUgY3Z0IHRvIGludDogaGYgdG8gdWgiLAogICAgIFZkVi51aFtpXSA9IGZsb2F0MTZf
dG9fdWludDE2X3NjYWxibihWdVYuaGZbaV0sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCwg
JmVudi0+aHZ4X2ZwX3N0YXR1cykpCi0tIAoyLjM0LjEKCg==

