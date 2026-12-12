Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4BC606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOIojpnA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtIosCMP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMi-0006AI-Gz; Sat, 12 Dec 2026 10:50:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMf-00067n-LA
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMd-0005qO-OW
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:25 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58WVN1661771
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nqdzslOHG918BWOPcU3c2ODS3RX1obz98aLUzEIRWJc=; b=FOIojpnAHdGEQ0+N
 GZFmGHoOQNx4hyfTWZu8nA3O1Hq14k1QRdx4V5BHDRpi2Q8KI7DYsLkqFtAL4lh1
 PDe8AeOV7vINFQmLgiZCZG66j6wd4RaAW0M/Z2NtDtF2ODlcZ/e6eRxlUlkk8CCY
 WBWMPqQ8ck1+G5V77u+bbUyioAOlM2/O+VKlNP/eAW48x6ua+yT12d73a9MAwn5w
 FNFWGb223uE17dLULH91AqdfIr7I43AZfm8NoBuXcXwimv8WzOa5GE8y4qdDyR6i
 PQTiijvWgso6HQetISxwCZeHGu0jovTHcpBGVhgDwGxfRM8yai0h6wkU0myX8jNE
 YqxAnw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt90hq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso3285798eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090622; x=1797695422; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nqdzslOHG918BWOPcU3c2ODS3RX1obz98aLUzEIRWJc=;
 b=XtIosCMPjuOE3jBf8McQraBXJ9wne/OgCB8czoEKT/kAFULzE7xcsLhVJSmbWiTkHY
 1eeH2E+YACBcZbRKI9kfa8ojqIF1ffG8voibT+XrQRLs7/mPiJSutHI2WhU8HXD4c9m0
 /jur/xtHN+ha95GqYBteQDLH31f3pnKyMvXMbIL+O4V1e3zUqdnqxXLenQ1/fMzP8ptr
 kAzQjvxf7mbTCOpIEQuRXI6Am+OJ0sYmrTYTGt9hfZdtsvs3eccSw/PVNHubmlFmTwgP
 2sMN6deLhHUC+sZog31DNV9j4kppaX5nI0njkHlwOkx49zeWCHcVsu2pKTUtctdTweZv
 F7Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090622; x=1797695422;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nqdzslOHG918BWOPcU3c2ODS3RX1obz98aLUzEIRWJc=;
 b=2TYnQuN7JPM/2No0wSaVaV4KkqxhqMO1+ANAXxCo5GDhazo8sls5bIaqZroOMVrqdL
 gela4fOJIo9fMNEznNjGaGUOUY/JJK8etv0oRmsI45wO8lhg5QgFtVMFDikpToRJNykY
 6g8r/sSowKlNIQYx5ia5ElPKDw/aK2uD9qa+ykkQMOBBYB1sRCL/ALlqC8d+7TUiHKK4
 XaZrF9DMdVRWpAvxP1CGm2QVGFhd1ynPiBI71iHiz4WPuoTFB2ksOViJ0uRmefzD9LfJ
 zoowl1Hw4D016UQKQxCH6NKDQg/jEmGgRi1i8qHZMn6mic639lSTLLilfmToeguA08BM
 Kr4Q==
X-Gm-Message-State: AB4q+uFvmYABIwMnBXyk6ggK9fUbZIs0L+UQOzTo7aMTJJpOW9gnFdVo
 Z0UCCURj+NlbTI4q8ZaIfaE168yPL5m8DOikvJ5mfIxO/ljMM1chYndzfY3HwERcNFmQVCMpAnH
 pFLom+qkt2j2I48rUWE92jPtNyOjUEp2WXV3lo/d9JIvaEws7AimuLwiSmWkKQOHrLg==
X-Gm-Gg: AZFdTZfnekNjA/hDaWFuWx+A5o7JgMgKE/k1Iejk0Xapqzk6H1DxKI8Vwet03lBA8ou
 93porlEFf4SDey/5tx7dy56dJ9E2GYHL3urmPGkkmDkF1w+Hnv/pxuthWOWawCBe7G09OUQ4Zm6
 VXParrYI18fQX3f5zbr2iKCaVqS+B7ajzUT+zoMRj4dBZ2tEvesue2zNeoDksvkaqDkOdZoWHyg
 19IG6xYFMpCBlYx4Pon/FMuzuVdlT0tilZoU1lnVMkQudrrXXAwBBTdHPH1UIP5AGbtAqNMNpeW
 TEXSAfUEPwZ8NHS/9HtWGGSlx1/iw81uY80U2oC/wpgZP5rdssig9CX46kO/3DnUO68XsguuhPd
 RTNm31c9XPHzbtPJbAkmmeZVR3RwVgza0MkuXEYxn2Z+OEABRtwG1OpsX2aF9oCUo+RXYl5TQ5V
 YfIg+BMkBKg4sHRHN1eIIK
X-Received: by 2002:a05:7300:3b1f:b0:387:3dd4:e79 with SMTP id
 5a478bee46e88-389f63ae0bfmr2340208eec.26.1797090621731; 
 Sat, 12 Dec 2026 07:50:21 -0800 (PST)
X-Received: by 2002:a05:7300:3b1f:b0:387:3dd4:e79 with SMTP id
 5a478bee46e88-389f63ae0bfmr2340171eec.26.1797090621013; 
 Sat, 12 Dec 2026 07:50:21 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:20 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 08/11] target/hexagon: pass hvx_fp_status to HVX int-to-hf
 conversions
Date: Sat, 12 Dec 2026 07:50:03 -0800
Message-Id: <20261212155006.1321281-9-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1d6d3e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=Ikghh_HcAzlsRJx9MS0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXwQvy+W9VPsct
 QSXqTwT7i7khVJFxAklA+Riu1cu06oKU6c0VlqAvjZhK2h0Y76bi9NFqY7AXnJYe9OIZxGG/wRH
 itVKFOLCAfTaZHGyx2YWKkieqG5c1ocPKR1vMD7w5YChbwna0gJcHOrGwsC6rGs0URVsbfGyTG1
 wAr+SeMv/P2lSdhrJ8vNzGpRAaQHC4w+6RjMPzvbH492Hr60haR6SlpiIQyfc3IqX2mri+NVDuH
 8QFHHO2B4zvQRFAzfnhIhXSrK8Oni6fdqAXQOq042nlR5y7Rc3zvuc6Va4OftM189fsoNLW1hBY
 0ElzgkJnT9Uy+FOQHP112zux7hJFFsEmQfOWWt7358HVOFpudw8V7bTQxEbwYgFBabulW13mjRP
 321xDU6/9DzmlVSlPj8tOxh96GMXdbBA2Iqbu0Hhnth1S+KSfuXhxHpoDJNXnBvUkh85PVl/pxS
 x12XiJyoks+qk6a2vOQ==
X-Proofpoint-ORIG-GUID: EuGYcFcGtaFbLFXT_HGl26RP_Qutdqzj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX7/Eo8Z1EntAr
 KVx3qmABvzBs/BHPsF/dkuUT1Xt5RhUPGfQkeeAi35Uq6AXGt7WVaj5WbztsxDKSMH9gCk+pU1s
 vC3dxuqDw+LeKoulknXXmtXkRtNIBTg=
X-Proofpoint-GUID: EuGYcFcGtaFbLFXT_HGl26RP_Qutdqzj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
OiBxZW11LXN0YWJsZUBub25nbnUub3JnClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFu
LmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiB0ZXN0cy90Y2cvaGV4YWdvbi9mcF9odnhfY3Z0
LmMgICAgICAgICB8IDQ3ICsrKysrKysrKysrKysrKysrKysrKysrKysrCiB0YXJnZXQvaGV4YWdv
bi9pbXBvcnRlZC9tbXZlYy9leHQuaWRlZiB8IDIwICsrKysrLS0tLS0tCiAyIGZpbGVzIGNoYW5n
ZWQsIDU3IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3Rlc3Rz
L3RjZy9oZXhhZ29uL2ZwX2h2eF9jdnQuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL2ZwX2h2eF9jdnQu
YwppbmRleCA3MTk2YmM5YTMzZC4uY2E4MmQwNmFiNjggMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9o
ZXhhZ29uL2ZwX2h2eF9jdnQuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9mcF9odnhfY3Z0LmMK
QEAgLTQwLDYgKzQwLDQ5IEBAIGludCBlcnI7CiAgICAgICAgIGNoZWNrX291dHB1dF8jI1RPKF9f
TElORV9fLCAxKTsgXAogICAgIH0KIAorREVGX1RFU1RfQ1ZUKGhmLCB1aCwgeyBcCisgICAgVEVT
VF9FWFAoaGYsIHVoLCAwLCBIRl96ZXJvKTsgXAorICAgIFRFU1RfRVhQKGhmLCB1aCwgMSwgSEZf
b25lKTsgXAorICAgIFRFU1RfRVhQKGhmLCB1aCwgMiwgSEZfdHdvKTsgXAorICAgIFRFU1RfRVhQ
KGhmLCB1aCwgMjA0OSwgcmF3X2hmKChfRmxvYXQxNikyMDQ4KSk7IC8qIHJvdW5kcyBET1dOICov
IFwKKyAgICBURVNUX0VYUChoZiwgdWgsIDIwNTEsIHJhd19oZigoX0Zsb2F0MTYpMjA1MikpOyAv
KiByb3VuZHMgVVAgKi8gXAorICAgIFRFU1RfRVhQKGhmLCB1aCwgVUlOVDE2X01BWCwgSEZfSU5G
KTsgLyogb3ZlcmZsb3dzICovIFwKK30pCisKK0RFRl9URVNUX0NWVChoZiwgaCwgeyBcCisgICAg
VEVTVF9FWFAoaGYsIGgsIDAsIEhGX3plcm8pOyBcCisgICAgVEVTVF9FWFAoaGYsIGgsIDEsIEhG
X29uZSk7IFwKKyAgICBURVNUX0VYUChoZiwgaCwgLTIsIEhGX25lZ190d28pOyBcCisgICAgVEVT
VF9FWFAoaGYsIGgsIDIwNDksIHJhd19oZigoX0Zsb2F0MTYpMjA0OCkpOyAvKiByb3VuZHMgRE9X
TiAqLyBcCisgICAgVEVTVF9FWFAoaGYsIGgsIDIwNTEsIHJhd19oZigoX0Zsb2F0MTYpMjA1Mikp
OyAvKiByb3VuZHMgVVAgKi8gXAorICAgIFRFU1RfRVhQKGhmLCBoLCBJTlQxNl9NSU4sIHJhd19o
ZigoX0Zsb2F0MTYpSU5UMTZfTUlOKSk7IFwKK30pCisKKy8qCisgKiBUaGUgd2lkZW5pbmcgY29u
dmVyc2lvbnMgZnJvbSBieXRlcyBwcm9kdWNlIGEgdmVjdG9yIHBhaXI6CisgKiAgICBWZGQudlsw
XS5oZlsyKmldICAgPSBPUChWdS5GUk9NWzQqaV0pOworICogICAgVmRkLnZbMF0uaGZbMippKzFd
ID0gT1AoVnUuRlJPTVs0KmkrMV0pOworICogICAgVmRkLnZbMV0uaGZbMippXSAgID0gT1AoVnUu
RlJPTVs0KmkrMl0pOworICogICAgVmRkLnZbMV0uaGZbMippKzFdID0gT1AoVnUuRlJPTVs0Kmkr
M10pOworICovCisjZGVmaW5lIERFRl9URVNUX0NWVF9XSURFTihGUk9NLCBNVUwsIEFERCkgXAor
ICAgIHN0YXRpYyB2b2lkIHRlc3RfdmN2dF9oZl8jI0ZST00odm9pZCkgXAorICAgIHsgXAorICAg
ICAgICBIVlhfVmVjdG9yUGFpciAqaHZ4X291dHB1dCA9IChIVlhfVmVjdG9yUGFpciAqKSZvdXRw
dXRbMF07IFwKKyAgICAgICAgSFZYX1ZlY3RvciBidWZmZXI7IFwKKyAgICAgICAgbWVtc2V0KGV4
cGVjdCwgMCwgc2l6ZW9mKGV4cGVjdCkpOyBcCisgICAgICAgIGZvciAoaW50IGkgPSAwOyBpIDwg
TUFYX1ZFQ19TSVpFX0JZVEVTOyBpKyspIHsgXAorICAgICAgICAgICAgKChNTVZlY3RvciAqKSZi
dWZmZXIpLT5GUk9NW2ldID0gaSAqIE1VTCArIEFERDsgXAorICAgICAgICAgICAgZXhwZWN0Wyhp
ICUgNCkgLyAyXS5oZlsyICogKGkgLyA0KSArIChpICUgMildID0gXAorICAgICAgICAgICAgICAg
IHJhd19oZigoX0Zsb2F0MTYpKCgoTU1WZWN0b3IgKikmYnVmZmVyKS0+RlJPTVtpXSkpOyBcCisg
ICAgICAgIH0gXAorICAgICAgICAqaHZ4X291dHB1dCA9IFE2X1doZl92Y3Z0X1YjI0ZST00oYnVm
ZmVyKTsgXAorICAgICAgICBjaGVja19vdXRwdXRfaGYoX19MSU5FX18sIDIpOyBcCisgICAgfQor
CitERUZfVEVTVF9DVlRfV0lERU4odWIsIDMsIDEpCitERUZfVEVTVF9DVlRfV0lERU4oYiwgNSwg
NykKKwogREVGX1RFU1RfQ1ZUKHVoLCBoZiwgeyBcCiAgICAgVEVTVF9FWFAodWgsIGhmLCBIRl9R
TmFOLCBVSU5UMTZfTUFYKTsgXAogICAgIFRFU1RfRVhQKHVoLCBoZiwgSEZfU05hTiwgVUlOVDE2
X01BWCk7IFwKQEAgLTIwNCw2ICsyNDcsMTAgQEAgc3RhdGljIHZvaWQgdGVzdF92Y29udl9iZl9z
Zih2b2lkKQogCiBpbnQgbWFpbih2b2lkKQogeworICAgIHRlc3RfdmN2dF9oZl91aCgpOworICAg
IHRlc3RfdmN2dF9oZl9oKCk7CisgICAgdGVzdF92Y3Z0X2hmX3ViKCk7CisgICAgdGVzdF92Y3Z0
X2hmX2IoKTsKICAgICB0ZXN0X3ZjdnRfdWhfaGYoKTsKICAgICB0ZXN0X3ZjdnRfaF9oZigpOwog
ICAgIHRlc3RfdmN2dF91Yl9oZigpOwpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vaW1wb3J0
ZWQvbW12ZWMvZXh0LmlkZWYgYi90YXJnZXQvaGV4YWdvbi9pbXBvcnRlZC9tbXZlYy9leHQuaWRl
ZgppbmRleCBhYTc0ZjRmNDIzYS4uZTVjNGM3MDM4MTYgMTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhh
Z29uL2ltcG9ydGVkL21tdmVjL2V4dC5pZGVmCisrKyBiL3RhcmdldC9oZXhhZ29uL2ltcG9ydGVk
L21tdmVjL2V4dC5pZGVmCkBAIC0zMDk3LDE3ICszMDk3LDE3IEBAIEVYVElOU04oVjZfIyNUQUcs
IFNZTlRBWCwgXAogCiBJVEVSQVRPUl9JTlNOX0lFRUVfRlBfRE9VQkxFXzE2KDMyLCAgdmN2dF9o
Zl91YiwgIlZkZDMyLmhmPXZjdnQoVnUzMi51YikiLAogICAgICJWZWN0b3IgSUVFRSBjdnQgZnJv
bSBpbnQ6IHViIHdpZGVuIHRvIGhmIiwKLSAgICBWZGRWLnZbMF0uaGZbMippXSAgID0gdWludDY0
X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi51Yls0KmldLCBmbG9hdF9yb3VuZF9uZWFyZXN0X2V2ZW4s
IDApOwotICAgIFZkZFYudlswXS5oZlsyKmkrMV0gPSB1aW50NjRfdG9fZmxvYXQxNl9zY2FsYm4o
VnVWLnViWzQqaSsxXSwgZmxvYXRfcm91bmRfbmVhcmVzdF9ldmVuLCAwKTsKLSAgICBWZGRWLnZb
MV0uaGZbMippXSAgID0gdWludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi51Yls0KmkrMl0sIGZs
b2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCk7Ci0gICAgVmRkVi52WzFdLmhmWzIqaSsxXSA9IHVp
bnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYudWJbNCppKzNdLCBmbG9hdF9yb3VuZF9uZWFyZXN0
X2V2ZW4sIDApKQorICAgIFZkZFYudlswXS5oZlsyKmldICAgPSB1aW50NjRfdG9fZmxvYXQxNl9z
Y2FsYm4oVnVWLnViWzQqaV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpOworICAgIFZkZFYudlsw
XS5oZlsyKmkrMV0gPSB1aW50NjRfdG9fZmxvYXQxNl9zY2FsYm4oVnVWLnViWzQqaSsxXSwgMCwg
JmVudi0+aHZ4X2ZwX3N0YXR1cyk7CisgICAgVmRkVi52WzFdLmhmWzIqaV0gICA9IHVpbnQ2NF90
b19mbG9hdDE2X3NjYWxibihWdVYudWJbNCppKzJdLCAwLCAmZW52LT5odnhfZnBfc3RhdHVzKTsK
KyAgICBWZGRWLnZbMV0uaGZbMippKzFdID0gdWludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi51
Yls0KmkrM10sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogCiBJVEVSQVRPUl9JTlNOX0lFRUVf
RlBfRE9VQkxFXzE2KDMyLCAgdmN2dF9oZl9iLCAgIlZkZDMyLmhmPXZjdnQoVnUzMi5iKSIsCiAg
ICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogYiB3aWRlbiB0byBoZiIsCi0gICAgVmRkVi52
WzBdLmhmWzIqaV0gICA9IGludDY0X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQqaV0sIGZsb2F0
X3JvdW5kX25lYXJlc3RfZXZlbiwgMCk7Ci0gICAgVmRkVi52WzBdLmhmWzIqaSsxXSA9IGludDY0
X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQqaSsxXSwgZmxvYXRfcm91bmRfbmVhcmVzdF9ldmVu
LCAwKTsKLSAgICBWZGRWLnZbMV0uaGZbMippXSAgID0gaW50NjRfdG9fZmxvYXQxNl9zY2FsYm4o
VnVWLmJbNCppKzJdLCBmbG9hdF9yb3VuZF9uZWFyZXN0X2V2ZW4sIDApOwotICAgIFZkZFYudlsx
XS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYuYls0KmkrM10sIGZsb2F0
X3JvdW5kX25lYXJlc3RfZXZlbiwgMCkpCisgICAgVmRkVi52WzBdLmhmWzIqaV0gICA9IGludDY0
X3RvX2Zsb2F0MTZfc2NhbGJuKFZ1Vi5iWzQqaV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpOwor
ICAgIFZkZFYudlswXS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYuYls0
KmkrMV0sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpOworICAgIFZkZFYudlsxXS5oZlsyKmldICAg
PSBpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYuYls0KmkrMl0sIDAsICZlbnYtPmh2eF9mcF9z
dGF0dXMpOworICAgIFZkZFYudlsxXS5oZlsyKmkrMV0gPSBpbnQ2NF90b19mbG9hdDE2X3NjYWxi
bihWdVYuYls0KmkrM10sIDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogCiAvKgogICogVGhlIHZj
dnQyIHZhcmlhbnRzIGRpZmZlciBmcm9tIHZjdnQgb25seSBpbiB3aGljaCBzb3VyY2UgZWxlbWVu
dHMgbGFuZCBpbgpAQCAtMzEzNSwxMCArMzEzNSwxMCBAQCBJVEVSQVRPUl9JTlNOX0lFRUVfRlBf
RE9VQkxFXzMyKDMyLCB2Y3Z0X3NmX2hmLCAiVmRkMzIuc2Y9dmN2dChWdTMyLmhmKSIsCiAKIElU
RVJBVE9SX0lOU05fSUVFRV9GUF8xNigxNiwgICAgdmN2dF9oZl91aCwgIlZkMzIuaGY9dmN2dChW
dTMyLnVoKSIsCiAgICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogdWggdG8gaGYiLAotICAg
IFZkVi5oZltpXSA9IHVpbnQ2NF90b19mbG9hdDE2X3NjYWxibihWdVYudWhbaV0sIGZsb2F0X3Jv
dW5kX25lYXJlc3RfZXZlbiwgMCkpCisgICAgVmRWLmhmW2ldID0gdWludDY0X3RvX2Zsb2F0MTZf
c2NhbGJuKFZ1Vi51aFtpXSwgMCwgJmVudi0+aHZ4X2ZwX3N0YXR1cykpCiBJVEVSQVRPUl9JTlNO
X0lFRUVfRlBfMTYoMTYsICAgIHZjdnRfaGZfaCwgICJWZDMyLmhmPXZjdnQoVnUzMi5oKSIsCiAg
ICAgIlZlY3RvciBJRUVFIGN2dCBmcm9tIGludDogaCB0byBoZiIsCi0gICAgVmRWLmhmW2ldID0g
aW50NjRfdG9fZmxvYXQxNl9zY2FsYm4oVnVWLmhbaV0sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZl
biwgMCkpCisgICAgVmRWLmhmW2ldID0gaW50NjRfdG9fZmxvYXQxNl9zY2FsYm4oVnVWLmhbaV0s
IDAsICZlbnYtPmh2eF9mcF9zdGF0dXMpKQogSVRFUkFUT1JfSU5TTl9JRUVFX0ZQXzE2XzMyKDE2
LCB2Y3Z0X3VoX2hmLCAiVmQzMi51aD12Y3Z0KFZ1MzIuaGYpIiwKICAgICAiVmVjdG9yIElFRUUg
Y3Z0IHRvIGludDogaGYgdG8gdWgiLAogICAgIFZkVi51aFtpXSA9IGZsb2F0MTZfdG9fdWludDE2
X3NjYWxibihWdVYuaGZbaV0sIGZsb2F0X3JvdW5kX25lYXJlc3RfZXZlbiwgMCwgJmVudi0+aHZ4
X2ZwX3N0YXR1cykpCi0tIAoyLjM0LjEKCg==

