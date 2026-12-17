Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31799606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjNK4l6r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W8G1QFCd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0t6-0003MF-Tf; Wed, 16 Dec 2026 21:06:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0t0-0003D0-Dn
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sy-0002pR-GV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:26 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuCkR3099945
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qCEDDXXhXC6CuNLhWpQzU7vkv21dG7T7jiCZVNXuba0=; b=WjNK4l6rimfqaETl
 TTaTbPX24hjJblYY+wvTaXfLU8kKqfWpSQXCkFt4+1RKOCUz0y9+hWJrjGpttATZ
 oQItJRQm3DMt3UxavL5PsXvCt79ApJplZoFiD8sxu9cypf8PLJSWJmuR+fdFbLEP
 IPfM7BBQ5Uzz2Tw33Zir2iQr1UZRnThyWJzIOoyElB4U8IZUzqvp34rye5x/mEo+
 KnQMydA05oP3rvnerFnkFYcD+6xx48E2RwGdoDZeZHrJm81ExTCW0+2JMdlvBR9u
 L3YV4kAqYPetYkD9ho31TVYC1WeBRsIqQ55gNMOCnqlxXprIzYVQOaqxLf7DgX2K
 4n1pug==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73e6a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso227262eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473171; x=1798077971; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qCEDDXXhXC6CuNLhWpQzU7vkv21dG7T7jiCZVNXuba0=;
 b=W8G1QFCdo4bcSxpGbEGAx1fvr4oKkb7/Qqo7nqS6h4hyInb+PHgnQclCe6VI1kzRg2
 6rmDlnxH4rIcp7CwK5lEtA4bOgs8DXmuySqOj5bE4BIRwynICfpjFaWIvx0bSfahnFQ5
 D5MU8NpesZ5/pvuIy3IAG9TbNEsxx39zEyO9InKKZCLv0WilGD4xDl0MdLUtUHLh1qHr
 oK3Fo1F9ploF/6urbMvvyzK1gsxEogwtXvNewBBVBm+OTXwT0ld+eywp/Rr8QlGREpKL
 tqlz3akISJNPvAVzPvO4Z4OqPCyeOuavdfsK/WCTThrPUKHR6JhieTMgOAvt4EQAnZOH
 VFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473171; x=1798077971;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qCEDDXXhXC6CuNLhWpQzU7vkv21dG7T7jiCZVNXuba0=;
 b=u5ugKbmpf4Dt1hfkkoRpamuWMFOlpT1bvUUoNWmCUu1qd14fJiya+/F6Fx7q2mMwAw
 l/V+zBREPU9teSuqHMQHz9i/V2+VHe4ZgSwWlAkhlrtcEDktazFjk2Wd8YhFHbuoGNUg
 M/IEYCVfAlsBo4EkV5MkwERZgAqa53auP7jNcWT8PNdmJdK9i2YFcrtQ15dyAonbfnNi
 vlszXfami/XJ6tdk0ow2MpyNh9fhMDMSBZa9B7J3eqQvXNgDUdokoGqVYs13vNk/GH4A
 BHgM/4MXgXsq9frcTyhhjGV5J3lwDRToKltp6dGR90efA3hVJMRJsSWxVcGqSghgCIVj
 rcHA==
X-Gm-Message-State: AB4q+uG9VHgTtFJYT9bcOmQr/LanEX7qOo5homkeDlw6AVX6NQuTPdjb
 BqVUZsmtl3kJuX1DRMVRngc5OJWgMz9LYd9UMAZo0cpXTOnLwJXtDHw/Bslq3iRcsoSWTXG/z1x
 dnIQwwzWn9aBCknHRtrWkyo0yltu+xKjO2TwOnjU/NDWixX6kYwXO3IxLLrF0hImvng==
X-Gm-Gg: AZFdTZdw+uJOOEgXoqDAyJutdYRR6qCYKljqWubpA/J/LYxdFfuoFzeI7qQjVQZqCfO
 /J2TXHz4FWI6fHtc7qNZAvO+rVxfjhcweKrQkURs/6UpdD7u8wspUaO+b7FrXLzgAk7s7oW4+f+
 Gv/5pt6wdS2/1nutBjrFshE7kz1SqkuVI/iJi/5znzGekUvUGUXHeP6wLE13bIzUaycj5AY1KFs
 PONsDlmNBDwkauPVCplqAF4kUu2p9agKPe5AH7fqnuYU1Waep+42tYo+uy+leb/r3UCgTdIENid
 wMwpjGst8xv7+YVXZlK639Oz9DlBPKBDpcOZ1biUAyt4ddxNwrbVtRc9kTvOv7j0+TzNosWJLzV
 izpZAZ9jhqpv1bSs+TTwKZenXSANRWg/LHxDz+ExGVnlTQtp91508lnFCz2HCe/MO3KO+1rgw9H
 C4fErmwLpseHU49j84ZJ4OBjufA5u9VPMv
X-Received: by 2002:a05:7300:80d0:b0:386:e571:4bb4 with SMTP id
 5a478bee46e88-38a725da805mr279146eec.13.1797473170906; 
 Wed, 16 Dec 2026 18:06:10 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:386:e571:4bb4 with SMTP id
 5a478bee46e88-38a725da805mr279101eec.13.1797473170180; 
 Wed, 16 Dec 2026 18:06:10 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.06.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:06:07 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 34/35] tests/functional: boot Linux on qcs6490-cdsp under minivm
Date: Wed, 16 Dec 2026 18:05:02 -0800
Message-Id: <20261217020503.579134-35-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX1z+u8aKHffpI
 v2oU3pHXXQ5ZQyZuZVC3lGNzOdi4m8osaJkauYTwO/tPafgL/hv6UEc/9nvmu8m1bHVeoMO4Er2
 sDFeDaYuT6vsxtqZpxZzwU4oSW2Zvsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXyLTFK4/LQHIJ
 zR1UwpnHWef9LsDTZtATzp8MUZ7mf3Cfym0+wY1G/BxZasp+Pbfd7/YkpxRu139oVDYfKGz5b9A
 zzKlVAMRLp0e4rj2JwTtDb9WTkJutZSl0Nci8zjt31+j6fp3OKu/2gBuC9WyJRmXznIvFPvJz6+
 mOyCSRN91xm2raEay9R129ygnhXq+uBfEe/hkZS3anLMmGfROLnyV6iAEApAoEAi2FOHXYKlDoZ
 Cq539fjt+v5F4Gi6/eIW2P+qx/xeom9/bvMKLPmhk6v37IcHD1/S+L9FTgxlLZrYcYZyxl32vIX
 c4EOJuMgvMc8uTvwaSn7EgB2HnXqdIDZuzJ3Hktf2SCXAAy5Ux58Yp+3/BlcWkE2UzTbIgRMGdo
 uVTkGapmY3NIM0TC5bb6JXyDSoAisY0JnRm/s67DI2bLUFMC95yfSBV4OpOqEuc0MEjLS5xGvo7
 pDRtUtbSKrSA9XBSMYA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b234394 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=31VjCqSh2yczPLsY9a8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: uKmD0qf52p8rMQZ2nVbhzb0QuXEp6Jkm
X-Proofpoint-GUID: uKmD0qf52p8rMQZ2nVbhzb0QuXEp6Jkm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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

Qm9vdCB0aGUgSGV4YWdvbiBMaW51eCBrZXJuZWwgYW5kIGluaXRyYW1mcyBvbiBxY3M2NDkwLWNk
c3Agd2l0aAp0aGUgbWluaXZtIGZpcm13YXJlIGFzIC1iaW9zLgoKVGhlIHRlc3Qgc2V0cyBBU0FO
X09QVElPTlM9ZGV0ZWN0X3N0YWNrX3VzZV9hZnRlcl9yZXR1cm49MC4gIEluIEFTYW4KYnVpbGRz
LCB0aGF0IGRldGVjdGlvbiBnYXJiYWdlIGNvbGxlY3RzIHRoZSBmYWtlIHN0YWNrIGFmdGVyIGVh
Y2gKbG9uZ2ptcCBvdXQgb2YgdGhlIFRDRyBleGVjdXRpb24gbG9vcCwgYW5kIHRoZSBndWVzdCBk
b2VzIG5vdCBib290IGluCmFueSByZWFzb25hYmxlIHRpbWUuCgpSZXZpZXdlZC1ieTogUGllcnJp
Y2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2Zm
LWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGVzdHMv
ZnVuY3Rpb25hbC9oZXhhZ29uL21lc29uLmJ1aWxkICAgICAgICAgIHwgIDIgKwogdGVzdHMvZnVu
Y3Rpb25hbC9oZXhhZ29uL3Rlc3RfbWluaXZtX2xpbnV4LnB5IHwgNjEgKysrKysrKysrKysrKysr
KysrKwogMiBmaWxlcyBjaGFuZ2VkLCA2MyBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA3
NTUgdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfbWluaXZtX2xpbnV4LnB5CgpkaWZmIC0t
Z2l0IGEvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL21lc29uLmJ1aWxkIGIvdGVzdHMvZnVuY3Rp
b25hbC9oZXhhZ29uL21lc29uLmJ1aWxkCmluZGV4IDU2NWEwNTZhOTUxLi4yNjEzZjgxMDNhYyAx
MDA2NDQKLS0tIGEvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL21lc29uLmJ1aWxkCisrKyBiL3Rl
c3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZApAQCAtNyw2ICs3LDcgQEAgdGVzdHNf
aGV4YWdvbl9zeXN0ZW1fdGhvcm91Z2ggPSBbCiAgICdobHgnLAogICAnbGludXgnLAogICAnbWlu
aXZtJywKKyAgJ21pbml2bV9saW51eCcsCiBdCiAKIHRlc3RfaGV4YWdvbl90aW1lb3V0cyA9IHsK
QEAgLTE1LDQgKzE2LDUgQEAgdGVzdF9oZXhhZ29uX3RpbWVvdXRzID0gewogICAnc3lzdGVzdHMn
OiAxODAsCiAgICdobHgnOiAxODAsCiAgICdsaW51eCc6IDI0MCwKKyAgJ21pbml2bV9saW51eCc6
IDM2MCwKIH0KZGlmZiAtLWdpdCBhL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X21pbml2
bV9saW51eC5weSBiL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X21pbml2bV9saW51eC5w
eQpuZXcgZmlsZSBtb2RlIDEwMDc1NQppbmRleCAwMDAwMDAwMDAwMC4uOGZlNGM3OWMwOWIKLS0t
IC9kZXYvbnVsbAorKysgYi90ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9taW5pdm1fbGlu
dXgucHkKQEAgLTAsMCArMSw2MSBAQAorIyEvdXNyL2Jpbi9lbnYgcHl0aG9uMworIworIyBCb290
IExpbnV4IG9uIHRoZSBRQ1M2NDkwIENEU1AgbWFjaGluZSB3aXRoIG1pbml2bSBhcyB0aGUgZmly
bXdhcmUKKyMKKyMgQ29weXJpZ2h0IChjKSBRdWFsY29tbSBUZWNobm9sb2dpZXMsIEluYy4gYW5k
L29yIGl0cyBzdWJzaWRpYXJpZXMuCisjCisjIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwt
Mi4wLW9yLWxhdGVyCisKK2ltcG9ydCBvcworCitmcm9tIHFlbXVfdGVzdCBpbXBvcnQgTGludXhL
ZXJuZWxUZXN0LCBBc3NldAorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IGV4ZWNfY29tbWFuZF9hbmRf
d2FpdF9mb3JfcGF0dGVybgorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IHdhaXRfZm9yX2NvbnNvbGVf
cGF0dGVybgorCisKK2NsYXNzIE1pbmlWTUxpbnV4VGVzdChMaW51eEtlcm5lbFRlc3QpOgorICAg
IFJFUE8gPSAnaHR0cHM6Ly9hcnRpZmFjdHMuY29kZWxpbmFyby5vcmcvYXJ0aWZhY3RvcnknIFwK
KyAgICAgICAgICAgJy9jb2RlbGluYXJvLXRvb2xjaGFpbi1mb3ItaGV4YWdvbi8yMy4xLjInCisg
ICAgQVNTRVRfS0VSTkVMID0gXAorICAgICAgICBBc3NldChmJ3tSRVBPfS9xY3M2NDkwLWNkc3Av
dm1saW51eCcsCisgICAgICAgICAgICAgICcxOTA4ZTljNjg0ZGY0ZWI0NGQ3MDBjNDA5NmUxYjJm
NzNhZjY2NTJhODc0ZTM3N2NkOGM2YWYwZjU3NjBkNjZhJykKKyAgICBBU1NFVF9JTklUUkQgPSBc
CisgICAgICAgIEFzc2V0KGYne1JFUE99L3FjczY0OTAtY2RzcC9pbml0cmQnLAorICAgICAgICAg
ICAgICAnMmI5NTg5NDViMzhkYjU0MTQ1MDUxZjc2Yjg4NmY0MmRkNWRlZTcwZGIzOTlmNjIyMmNj
YzU0ODA4ZDZiZGQ2YicpCisKKyAgICBkZWYgdGVzdF9xY3M2NDkwX2Nkc3BfbWluaXZtX2xpbnV4
KHNlbGYpOgorICAgICAgICBzZWxmLnNldF9tYWNoaW5lKCdxY3M2NDkwLWNkc3AnKQorCisgICAg
ICAgIGtlcm5lbF9wYXRoID0gc2VsZi5BU1NFVF9LRVJORUwuZmV0Y2goKQorICAgICAgICBpbml0
cmRfcGF0aCA9IHNlbGYuQVNTRVRfSU5JVFJELmZldGNoKCkKKyAgICAgICAgc2VsZi52bS5zZXRf
Y29uc29sZSgpCisgICAgICAgIG9zLmVudmlyb25bJ0FTQU5fT1BUSU9OUyddID0gJzonLmpvaW4o
ZmlsdGVyKE5vbmUsIFsKKyAgICAgICAgICAgIG9zLmVudmlyb24uZ2V0KCdBU0FOX09QVElPTlMn
KSwKKyAgICAgICAgICAgICdkZXRlY3Rfc3RhY2tfdXNlX2FmdGVyX3JldHVybj0wJ10pKQorCisg
ICAgICAgICMgbWluaXZtIHRha2VzIHRoZSBwbGFjZSBvZiB0aGUgSDIgbG9hZGxpbnV4IGZpcm13
YXJlIGFuZCBoYW5kcyB0aGUKKyAgICAgICAgIyBtYWNoaW5lJ3MgZGV2aWNlIHRyZWUgb24gdG8g
dGhlIGtlcm5lbCBpdCBsb2FkcyBmcm9tIC1rZXJuZWwuCisgICAgICAgIHNlbGYudm0uYWRkX2Fy
Z3MoCisgICAgICAgICAgICAnLWJpb3MnLCAnaGV4YWdvbl9taW5pdm1fcWNzNjQ5MF9jZHNwJywK
KyAgICAgICAgICAgICcta2VybmVsJywga2VybmVsX3BhdGgsCisgICAgICAgICAgICAnLWluaXRy
ZCcsIGluaXRyZF9wYXRoLAorICAgICAgICAgICAgJy1hcHBlbmQnLCAnY29uc29sZT10dHlBTUEw
IG1lbT0yNDBNIGxwaj04OTEyNDA4MCByZGluaXQ9L2luaXQnLAorICAgICAgICApCisgICAgICAg
IHNlbGYudm0ubGF1bmNoKCkKKworICAgICAgICB3YWl0X2Zvcl9jb25zb2xlX3BhdHRlcm4oc2Vs
ZiwgJ1BsZWFzZSBwcmVzcyBFbnRlciB0byBhY3RpdmF0ZSB0aGlzICcKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICdjb25zb2xlLicsIGZhaWx1cmVfbWVzc2FnZT0nS2VybmVsIHBh
bmljJykKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0X2Zvcl9wYXR0ZXJuKHNlbGYsICcn
LCAnIyAnKQorCisgICAgICAgICMgQWxsIHNpeCBoYXJkd2FyZSB0aHJlYWRzIGFyZSBMaW51eCBD
UFVzCisgICAgICAgIGV4ZWNfY29tbWFuZF9hbmRfd2FpdF9mb3JfcGF0dGVybihzZWxmLCAnbnBy
b2MnLCAnNicpCisgICAgICAgIGV4ZWNfY29tbWFuZF9hbmRfd2FpdF9mb3JfcGF0dGVybihzZWxm
LCAndW5hbWUgLW0nLCAnaGV4YWdvbicpCisKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0
X2Zvcl9wYXR0ZXJuKHNlbGYsICdwb3dlcm9mZicsCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAnUmVxdWVzdGluZyBzeXN0ZW0gcG93ZXJvZmYnKQorICAgICAgICBz
ZWxmLnZtLndhaXQoKQorICAgICAgICBzZWxmLmFzc2VydEVxdWFsKHNlbGYudm0uZXhpdGNvZGUo
KSwgMCkKKworCitpZiBfX25hbWVfXyA9PSAnX19tYWluX18nOgorICAgIExpbnV4S2VybmVsVGVz
dC5tYWluKCkKLS0gCjIuMzQuMQoK

