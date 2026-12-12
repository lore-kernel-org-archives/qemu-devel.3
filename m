Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E47C606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXhfuc0s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYhgMbE/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMg-00068d-K9; Sat, 12 Dec 2026 10:50:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMb-00064u-RH
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:22 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMa-0005Z0-3O
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:21 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Xjg3027578
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 R/Cuzjpq6eMR8oYuSHNZVTkYllOezzJGvsMPfUiOSnE=; b=XXhfuc0s9GgTP98f
 +iSOiiyxZ14HPq7VNBDI0C5oqTBWJ7VcOdt9BAM1zWqLKDyanh8Zm3iQOiJ8JVE8
 lwwIhDAcZ/fpSLjGNIBr9oz1SRlzQiSUzWGhd/EbHcaVj++69lXBGqhJY1Xp823Z
 jxjWght8yNmPpXHQAGIvfE9stU2wtycBj3j61xm9x9DqyAExcnfRg/s7jw/QTnsd
 Fcs5l0CovEbLRsL7Ry+aUHdnjXi54A9M5zgqPx59gYQf29rF/nwLZ6LSjlIbYuk7
 JI3c4iY5f/ftLUAExL+o1vBwAr91AZSRTRTL0famTV2O0T8SHccweML4asupb9Dp
 bamcPg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv904f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-389fc8cd3c2so448532eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090618; x=1797695418; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R/Cuzjpq6eMR8oYuSHNZVTkYllOezzJGvsMPfUiOSnE=;
 b=DYhgMbE/EMMbe07d3Axn7mZE9vqsSCYbNR5cqNK7r7Vpg6/qbWoC5Mb9iXtQa3AhOx
 LT6LSLRTvPSe5Pab4adDAt3pyd59OlVd2TYgq1gX1l8KKOiAbqdHoJlmCz4u3Q057wmq
 Y2HVMM6rHqGAAEJV5FDDNXndIAX5srTZinySltgo1sjJzy4Oiv3AP0x/Cx4A+4zp0rfI
 ywM1ma5wL1gxmoeHp5wlphS4XasS8RbTk+PDzt/Id6kMRG3VTY5IhCVcFKxKpUynwDd5
 JffsY3vPu9zF1qt3KCZhJtRSPb9wXz7YP1aldxhZXXcm+iUDTfK+faWB9LJjpgErGSQ6
 ekkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090618; x=1797695418;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R/Cuzjpq6eMR8oYuSHNZVTkYllOezzJGvsMPfUiOSnE=;
 b=IyR0QMbEaFxhig8q5Vf8HB+lsCMJpE63a6l8yzqtxHeaZUMWgUsbh5yk8TLGJ6kaT1
 mf+Wgy8sLgl5SIrICyufkaqAcNw/fVXoiBSAICR+SmlDbdAkCdUWeqsUbT5Er0+TIRoS
 LzANhxq4+mz/kXLWbgzPAZchsDmlH1ir+18+VAMrFYZs+7bpgkjpB6DDze8KXie0Ujsw
 nbulX16ypxMsKAhQfXk80aRxLPPaEQSwNwQtHoB8lwZDkAE1I1EyO6erwT6UzWS4gzGw
 31OtZiuaQDavCeiBGSBVPgDzWgPwnbyU7lvfVhkBxyL1Rem+X6sz7O+NQb3VvPhc25jT
 xMFg==
X-Gm-Message-State: AB4q+uF2PmX5wkOY7Oj6/89YfW2gYPqDj+NdR6fAysKlKL1x0F8D6SZZ
 0A+OvjGfgIIddj2p63mBGdN2+7L9rgZcV4zhN3nCcdDe5v3qf5UCUrB17wfJEWgoU/7bbozSSHA
 3DnCJyytZhwqiF0BkDFH9tqlm6EMcylCGpCUaz4RXO5Ec/LL9PhUTwcEd4IwIMi+Odw==
X-Gm-Gg: AZFdTZeWvbWi4ZFO90zZVG/zuA1TWlquA4EeTiW9GH9Yv9rgt0XH70R8MsyP6lLcWRk
 cfDCnuTx8du5cFA+JJzURyLXvmqLZWobk4GfjZ0QWkhZxBA+FuB9CM64wChXdukQP7lBMzgHs3d
 hNfbUzTsc7iKxGauGXA1IsMjet0pgzMDSm53JVsTInDZXwsrO2MqsodtV1FXI7enSrkdUS9fiqi
 VLLcfx5VI2Htg6Bu9z+DT1cHyu087CeX24ebGX55fEZB1pOa8ksbOu+UE1szu4zYZuEzZu7V471
 6rOC0811JXMJKZzx/wY1nGuuFHLmDqdkz4RmaDTPMRpp/1ZzvzG3sYx3qH9wfMU32OsRTWi91Vl
 e0rKh5IsPANqaTVw54nRdrOYvJ4mrUfxG2AnPs69Ou0UIgVWxxs6caEmkGEdY5RQ9lUvg5PFTM8
 1CfDJOoC9G6I1lGhXn5QqN
X-Received: by 2002:a05:7300:2d04:b0:384:2662:a7fe with SMTP id
 5a478bee46e88-389fc80880fmr1444240eec.1.1797090617534; 
 Sat, 12 Dec 2026 07:50:17 -0800 (PST)
X-Received: by 2002:a05:7300:2d04:b0:384:2662:a7fe with SMTP id
 5a478bee46e88-389fc80880fmr1444216eec.1.1797090616977; 
 Sat, 12 Dec 2026 07:50:16 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:15 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 05/11] target/hexagon: fix QFloat overflow at the largest
 exponent
Date: Sat, 12 Dec 2026 07:50:00 -0800
Message-Id: <20261212155006.1321281-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX3VufLmdTAtUs
 84wX1s9Z0bqcCRLXEKw48XeO/fEW0gwFDcr9AyOd93b5vy7AmdRgNRN+uubFGDVjUVIOwAWA2GY
 WUH9KDTy42AZ5722AUhPttr2AWeG/Gs=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1d6d3a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=O2vCNSdHVEmkBw8Q7ogA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: EOIDT5nkITtyoBX7QGcwf_95fxbPohDS
X-Proofpoint-GUID: EOIDT5nkITtyoBX7QGcwf_95fxbPohDS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXzQouFRIRlfEz
 ZlJHQp35UpSfCT4gqirWjUv0zhfsF5/Iwd0Dn64dfOL+qT3GfYBFXyOkic/+3TvjV4XLC1aMmNN
 Ix2XN6iOwjq1kdV8HXzwznFYp6nHJM2Z1kEL/53gvwxsyrniCkVi/kKjFX7TqQnvFyfxyletV8+
 Usvt3mt8VelpkfrwfrQmyuNVl5N+2S536pIsBiiTx/AofdhuX4D3LFhneGzDyEKmJ7AOVt23WL6
 CCJ0hJJwqi9P+e4qrH7ektYsqvPz/XI67Spd+QAG+QRvV0EwzNyY45xCAqxL710lr3v6O7AUtv7
 Ic1Knhsx3e5NJH1OAYfRmHTqXzlkzKgkbtvdEXHD8gSO9cktq5xjzabDakCpyejRpqdQQ19CPLT
 wXyc1eac/nBp7sbQJWz2C0IzioJGU5Z+iDnpkpFSbJvUFa+q9Ve/FaBJPnHdL106PIrx+4Q7VjJ
 uUyAm2KnBZx2vL15ufQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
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

VGhlIGxhcmdlc3QgZXhwb25lbnQgb25seSBob2xkcyBhIHNpZ25pZmljYW5kIGxlc3MgdGhhbiBv
bmUsIHNvIGEgcmVzdWx0Cm9mIGV4YWN0bHkgMl4xNiBpbiBxZjE2IG92ZXJmbG93cyB0b28uCgpG
aXhlczogMjYzM2RhMWUxMjdmICgidGFyZ2V0L2hleGFnb246IGFkZCB0aGUgUUZsb2F0IGxvZ2lj
IikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8
YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL21tdmVjL2h2
eF9xZmxvYXQuYyB8IDkgKysrKysrKystCiB0ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMg
ICAgfCAzICsrKwogMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jIGIvdGFy
Z2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCmluZGV4IGJjZjZlYmNjZjRhLi4xODc3MGNm
MTNmOCAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCisrKyBi
L3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYwpAQCAtMjc2LDggKzI3NiwxNSBAQCB1
aW50NjRfdCBxZmxvYXRfcm91bmRfZXh0X3BhcnRzKHVuc2lnbmVkIHNpemUsIEZsb2F0UGFydHM2
NCBwYXJ0cywgaW50IGV4cCwKICAgICAgICAgICBwYXJ0cy5mcmFjID09IFVJTlQ2NF9DKDEpIDw8
IDYzKSkgewogICAgICAgICBleHArKzsKICAgICB9CisgICAgLyoKKyAgICAgKiBUaGUgbGFyZ2Vz
dCBleHBvbmVudCBvbmx5IGhvbGRzIGEgc2lnbmlmaWNhbmQgbGVzcyB0aGFuIG9uZSwgd2hpY2gK
KyAgICAgKiBpcyBhbHNvIHdoYXQgYSBuZWdhdGl2ZSBvbmUgbXVzdCBiZSwgbGVzcyBvciBlcXVh
bCB0byAtMS4KKyAgICAgKi8KICAgICBpZiAoZXhwID4gZW1heCB8fAotICAgICAgICAoZXhwID09
IGVtYXggJiYgcGFydHMuZnJhYyA+IChVSU5UNjRfQygxKSA8PCA2MykpKSB7CisgICAgICAgIChl
eHAgPT0gZW1heCAmJgorICAgICAgICAgKHBhcnRzLmV4cCA+IGV4cCB8fAorICAgICAgICAgIChw
YXJ0cy5leHAgPT0gZXhwICYmCisgICAgICAgICAgICghbmVnX3NpZyB8fCBwYXJ0cy5mcmFjID4g
KFVJTlQ2NF9DKDEpIDw8IDYzKSkpKSkpIHsKICAgICAgICAgcmV0dXJuIHFmbG9hdF9leHRfb3Zl
cmZsb3coc2l6ZSwgcGFydHMuc2lnbiwgbW9kZSk7CiAgICAgfQogICAgIGlmIChleHAgPCBlbWlu
KSB7CmRpZmYgLS1naXQgYS90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMgYi90ZXN0cy90
Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKaW5kZXggNzdlZTFkN2NiOGUuLjcyNzVlNzRjYjFjIDEw
MDY0NAotLS0gYS90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKKysrIGIvdGVzdHMvdGNn
L2hleGFnb24vcWZsb2F0X3Y4MS5jCkBAIC0zNjIsNiArMzYyLDkgQEAgc3RhdGljIHZvaWQgdGVz
dF9xZl9lbmNvZGluZyh2b2lkKQogICAgICAgICB7IFFPUF9NUFksIDB4YmMwMCwgMHgzYzAwLCAw
eGJmZWYgfSwKICAgICAgICAgeyBRT1BfTVBZLCAweGJjMDEsIDB4M2MwMywgMHhiZmFmIH0sCiAg
ICAgICAgIHsgUU9QX01QWSwgMHgwMDAxLCAweGRjMDAsIDB4ZmZlOSB9LAorICAgICAgICAvKiAy
XjE2IGlzIHRvbyBsYXJnZSwgYW5kIHNvIGlzIC0yXjE2ICovCisgICAgICAgIHsgUU9QX01QWSwg
MHg1YzAwLCAweDVjMDAsIDB4N2ZmZiB9LAorICAgICAgICB7IFFPUF9NUFksIDB4ZGMwMCwgMHg1
YzAwLCAweDgwMWYgfSwKICAgICB9OwogICAgIHN0YXRpYyBjb25zdCBzdHJ1Y3QgewogICAgICAg
ICBpbnQgb3A7Ci0tIAoyLjM0LjEKCg==

