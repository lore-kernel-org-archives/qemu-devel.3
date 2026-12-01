Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F80606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UGTbM/La;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YN7Wrr0v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhG-0005ny-BA; Tue, 01 Dec 2026 16:47:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh8-0005lo-Hh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh6-00060K-Ef
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:26 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1J1432627663
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tCzqFAVKyOq/SxhXzewak+8r2PjoM2oZ6J9vhlbqdUI=; b=UGTbM/LaRNGBqwRw
 blAQ2O1H+c5OmOzTWMF0z6KDXUtKsckeZyqXfkAQ+e/AaCBikQdFakP/rjSvhGBm
 lZn+oQe6rhEwUi4882gZQN9vKQTNWMVH/GXvh+0bDHG3QIVZHsfVm85mqC2HMuZt
 kz+tDY8BUpHVvJ7o53I5Sy5zAMjTbJ2NyxwPgV5okFV7aTDXsqjBLEwYRo/uMn4K
 AK14OG9mC6ST5JJBPHJAeNRf6TdqD5CbzSJKSTarJorlTMpCTyiBSxaYO6kz09Vw
 U6bZpa/fhIvZIv0bixXZnBKXdPvSUugaEHbD0HzaI8nWrTto0GCTdV26kNCPjuuv
 N2Wy8w==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7ap7a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:23 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b59dfe467eso2851100c88.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161642; x=1796766442; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tCzqFAVKyOq/SxhXzewak+8r2PjoM2oZ6J9vhlbqdUI=;
 b=YN7Wrr0viGtUfs0PcVVoLrQWQJKY6zSQImtOChvItI8Swim4z9M2Qe4RXF19x2HWLd
 wzftIa2VlOW+ClSd5yrocxlteK4vxBhv9sxn+wp7IWor1rFSSHpKdmqZQ9MnchWsT0LZ
 3MxsOCKL5Bg1R+q18kfvLrwRNgT7Sgh0s/yFS2uXElJSwuzAIsI7jw6MR3iu0PADdZus
 PXlJBe9Qzzalc5ERo7xvrRYe5hwG96QWpot75+s7s5cxcxij27YU1qBvByAV7GiDiIa7
 TWeGtiQQ4q2M/RFRl1U7mX1KuR9lXUUbQUoBfUolbIfZvQ9HeBV8iOpR4FJthIqzCeu5
 a6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161642; x=1796766442;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tCzqFAVKyOq/SxhXzewak+8r2PjoM2oZ6J9vhlbqdUI=;
 b=qMeq8zU2ZKxx/YzFQjydLK+f/UuKglm3TkebxaQ/bIFqbx2x5h8GBed5dsJkp/Cn+i
 YRRvck71WyXffBOx/YBS3uk07EVuyoA+WDm1MjvFf4EauEjeBYW6J0YqgEl3Ad+Ssoi3
 KLdzPc+NaTf13HnnjaYdvoZYrJtfvMx3TS/1D9lWQtmtJEKADmUBdUfk9+RjEM6NG6Mz
 MaZfRd1EGVh2R7enEHA9YeIyJS/wW9N0bwg0Ze2gHltHq8QZZ2IE2J3kLfHAVwcwi7CR
 gyjw79HNwL2l+VwdT05RGvqrO4EamSdHheE5wi4MoVMIKhfTakVGbQv42MYIaSR58sfq
 eR3w==
X-Gm-Message-State: APuU4Z/5LMJJ1VmSaUkH9XqLrCTGRdjJ7OM5XKXZ23jfANyhN8/VvCR9
 M9yn5RMI5zNWhCSKgwN2aFUnrxRriyTtfCUgxX7sumUtev97R38IunSuG2FzWudHa2yBemY8vNk
 iMdcdQLpplzSk9cshZ0KO0HOFTBjaATjmuyrGYG+U3/UM8AMs14LpTmCCnQ0tSVNDKg==
X-Gm-Gg: AZFdTZcT6fi07hzc2UznY4Dj2a2SBMqsc4w/Yi79whUIEdjlqA/EUPrdgew7jh1eCM1
 yIuc7SRcLtuI3e17kyroqYcEQkunFePUODe9P71vs8sEwuEpxBE5DXHjVp2J+k/9SU0vBCGepbL
 1Zd+67PmD5+2djwxnwz3awDlIruvL42VX0cUVuXQlRFy9laAxCbDFIaqXsXMe43VK4rZJCRC01G
 5YqHJRD2N/JpqccT/gwEyU9cvmPHDxcsRFajbslkiIGZW4FIYt4xPp3WOwhFP4XJ1OMYRNg5nMR
 6+05bEu3vVkZ60YZwyCzVGAk8Kd0mHZGGohpZITvN+MwSxji5EDBsLsc3a6gYqQbJqJ/nuYfiWo
 cnD42cJL9b+V++coEFVw1G4WjD6hOKYvPkOpTre3RhH7OWhXhYZwg2n3FN7kdjqx594wlSFVyOn
 dzfrhzH/dzd9H5wtpX8Lwa
X-Received: by 2002:a05:701b:291c:b0:1b5:8967:b255 with SMTP id
 a92af1059eb24-1b58967d724mr20735783c88.28.1796161642052; 
 Tue, 01 Dec 2026 13:47:22 -0800 (PST)
X-Received: by 2002:a05:701b:291c:b0:1b5:8967:b255 with SMTP id
 a92af1059eb24-1b58967d724mr20735758c88.28.1796161641479; 
 Tue, 01 Dec 2026 13:47:21 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:21 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 3/6] pc-bios: install and document the minivm firmware
Date: Tue,  1 Dec 2026 13:47:12 -0800
Message-Id: <20261201214715.3042464-4-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX3H7Ns2/YoW1i
 Ftd2A57jJwANoajQqGsNr3X/ECy6U8tl22pTJ9EOSEzvdfREyx3KaCxflXDqSzQbxQRoCDE3e7q
 IpSlFim8KPbE3mJ7O8S5Hg7l3qbrXMy2CYdKkbkG8+YvOqMIudMhkoRIa7tuOcn5XHbsTz2LubD
 bp49+UMQNCo6WX+Soff0mk6vOAs8z9cBlwAk80TIm90z1ycf4V3ONHqUiDSAp43mKsoigJnUJkA
 jnMQkrWKM2wajI1XRNZDzo0uHFKykzogFWID87leO4OPvsrP2TdYQYBOIFSAA5bKTUdEH0pTe7Z
 /7cjaCiO1583FmzWKtLPYgQJ9CvPceBPUCp2HgDzne8kGHoGYDp6nlGb1XxDQpg6i5PT/eXQorU
 YOwGtOJhgeRxPcGjApQ1yceDnO/3zeXuZgE7E2sUh17j7GAIePza1fvxzlnGSaF4xzPvLUuDRUV
 lgher0n9EiZG+ILSDVg==
X-Proofpoint-ORIG-GUID: hPXPq6tAXo-ZAyP3mkqGyc-f7Cbzl1vZ
X-Proofpoint-GUID: hPXPq6tAXo-ZAyP3mkqGyc-f7Cbzl1vZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX5kywUVnTZ+lQ
 +sKefn++dd9jFN+TU5+hmLxVt00Gn8pAQdMxLchI8Hws+Dbj+jnYJGHb8KQYQw0x7sQZbQoxxcy
 QEkKX+3m29CmCIUQGO6L0y+QrOrzRKU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f406b cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=hXv5TYjIVEqEmmmGEeEA:9
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010086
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgot
LS0KIHBjLWJpb3MvUkVBRE1FICAgICAgICAgICAgICAgICAgICAgfCAgNCArKysrCiBwYy1iaW9z
L2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0IHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiBwYy1iaW9zL21lc29uLmJ1aWxkICAgICAgICAgICAgICAgIHwgIDcgKysrKysrKwog
MyBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGMt
Ymlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dAoKZGlmZiAtLWdpdCBhL3BjLWJpb3MvUkVB
RE1FIGIvcGMtYmlvcy9SRUFETUUKaW5kZXggNjYxZmVkZGYzYWMuLjE1Y2MxMTZjY2ZhIDEwMDY0
NAotLS0gYS9wYy1iaW9zL1JFQURNRQorKysgYi9wYy1iaW9zL1JFQURNRQpAQCAtOCw2ICs4LDEw
IEBACiAgIHZpYSAibWFrZSAtQyByb21zIGhleGFnb24tPG1hY2hpbmU+Ii4gIEgyIGlzIGRpc3Ry
aWJ1dGVkIHVuZGVyIHRoZSB0ZXJtcwogICBnaXZlbiBpbiAiaGV4YWdvbi1oeXBlcnZpc29yLWxp
Y2Vuc2UudHh0Ii4KIAorLSBoZXhhZ29uX21pbml2bV88bWFjaGluZT4gYXJlIG1pbml2bSwgYSBI
ZXhhZ29uIFZpcnR1YWwgTWFjaGluZSBtb25pdG9yLgorICAoc3JjIGh0dHBzOi8vZ2l0bGFiLmNv
bS9xZW11LXByb2plY3QvaGV4YWdvbk1WTSkuCisgIG1pbml2bSBpcyBkaXN0cmlidXRlZCB1bmRl
ciB0aGUgdGVybXMgaW4gImhleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0Ii4KKwogLSBUaGUgVkdB
IEJJT1MgYW5kIHRoZSBDaXJydXMgVkdBIEJJT1MgY29tZSBmcm9tIHRoZSBMR1BMIFZHQSBiaW9z
CiAgIHByb2plY3QgKGh0dHA6Ly93d3cubm9uZ251Lm9yZy92Z2FiaW9zLykuCiAKZGlmZiAtLWdp
dCBhL3BjLWJpb3MvaGV4YWdvbi1taW5pdm0tbGljZW5zZS50eHQgYi9wYy1iaW9zL2hleGFnb24t
bWluaXZtLWxpY2Vuc2UudHh0Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAw
Li4xNWJlYTE0MjA1ZQotLS0gL2Rldi9udWxsCisrKyBiL3BjLWJpb3MvaGV4YWdvbi1taW5pdm0t
bGljZW5zZS50eHQKQEAgLTAsMCArMSwzMCBAQAorCitDb3B5cmlnaHQgKGMpIDIwMTMsIFRoZSBM
aW51eCBGb3VuZGF0aW9uLiBBbGwgcmlnaHRzIHJlc2VydmVkLgorCitSZWRpc3RyaWJ1dGlvbiBh
bmQgdXNlIGluIHNvdXJjZSBhbmQgYmluYXJ5IGZvcm1zLCB3aXRoIG9yIHdpdGhvdXQKK21vZGlm
aWNhdGlvbiwgYXJlIHBlcm1pdHRlZCAoc3ViamVjdCB0byB0aGUgbGltaXRhdGlvbnMgaW4gdGhl
CitkaXNjbGFpbWVyIGJlbG93KSBwcm92aWRlZCB0aGF0IHRoZSBmb2xsb3dpbmcgY29uZGl0aW9u
cyBhcmUgbWV0OgorCisgICAgKiBSZWRpc3RyaWJ1dGlvbnMgb2Ygc291cmNlIGNvZGUgbXVzdCBy
ZXRhaW4gdGhlIGFib3ZlIGNvcHlyaWdodAorICAgICAgbm90aWNlLCB0aGlzIGxpc3Qgb2YgY29u
ZGl0aW9ucyBhbmQgdGhlIGZvbGxvd2luZyBkaXNjbGFpbWVyLgorICAgICogUmVkaXN0cmlidXRp
b25zIGluIGJpbmFyeSBmb3JtIG11c3QgcmVwcm9kdWNlIHRoZSBhYm92ZSBjb3B5cmlnaHQKKyAg
ICAgIG5vdGljZSwgdGhpcyBsaXN0IG9mIGNvbmRpdGlvbnMgYW5kIHRoZSBmb2xsb3dpbmcgZGlz
Y2xhaW1lciBpbiB0aGUKKyAgICAgIGRvY3VtZW50YXRpb24gYW5kL29yIG90aGVyIG1hdGVyaWFs
cyBwcm92aWRlZCB3aXRoIHRoZQorICAgICAgZGlzdHJpYnV0aW9uLgorICAgICogTmVpdGhlciB0
aGUgbmFtZSBvZiB0aGUgTGludXggRm91bmRhdGlvbiBub3IgdGhlIG5hbWVzIG9mIGl0cworICAg
ICAgY29udHJpYnV0b3JzIG1heSBiZSB1c2VkIHRvIGVuZG9yc2Ugb3IgcHJvbW90ZSBwcm9kdWN0
cyBkZXJpdmVkCisgICAgICBmcm9tIHRoaXMgc29mdHdhcmUgd2l0aG91dCBzcGVjaWZpYyBwcmlv
ciB3cml0dGVuIHBlcm1pc3Npb24uCisKK05PIEVYUFJFU1MgT1IgSU1QTElFRCBMSUNFTlNFUyBU
TyBBTlkgUEFSVFknUyBQQVRFTlQgUklHSFRTIEFSRQorR1JBTlRFRCBCWSBUSElTIExJQ0VOU0Uu
ICBUSElTIFNPRlRXQVJFIElTIFBST1ZJREVEIEJZIFRIRSBDT1BZUklHSFQKK0hPTERFUlMgQU5E
IENPTlRSSUJVVE9SUyAiQVMgSVMiIEFORCBBTlkgRVhQUkVTUyBPUiBJTVBMSUVECitXQVJSQU5U
SUVTLCBJTkNMVURJTkcsIEJVVCBOT1QgTElNSVRFRCBUTywgVEhFIElNUExJRUQgV0FSUkFOVElF
UyBPRgorTUVSQ0hBTlRBQklMSVRZIEFORCBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9T
RSBBUkUKK0RJU0NMQUlNRUQuIElOIE5PIEVWRU5UIFNIQUxMIFRIRSBDT1BZUklHSFQgT1dORVIg
T1IgQ09OVFJJQlVUT1JTIEJFCitMSUFCTEUgRk9SIEFOWSBESVJFQ1QsIElORElSRUNULCBJTkNJ
REVOVEFMLCBTUEVDSUFMLCBFWEVNUExBUlksIE9SCitDT05TRVFVRU5USUFMIERBTUFHRVMgKElO
Q0xVRElORywgQlVUIE5PVCBMSU1JVEVEIFRPLCBQUk9DVVJFTUVOVCBPRgorU1VCU1RJVFVURSBH
T09EUyBPUiBTRVJWSUNFUzsgTE9TUyBPRiBVU0UsIERBVEEsIE9SIFBST0ZJVFM7IE9SCitCVVNJ
TkVTUyBJTlRFUlJVUFRJT04pIEhPV0VWRVIgQ0FVU0VEIEFORCBPTiBBTlkgVEhFT1JZIE9GIExJ
QUJJTElUWSwKK1dIRVRIRVIgSU4gQ09OVFJBQ1QsIFNUUklDVCBMSUFCSUxJVFksIE9SIFRPUlQg
KElOQ0xVRElORyBORUdMSUdFTkNFCitPUiBPVEhFUldJU0UpIEFSSVNJTkcgSU4gQU5ZIFdBWSBP
VVQgT0YgVEhFIFVTRSBPRiBUSElTIFNPRlRXQVJFLCBFVkVOCitJRiBBRFZJU0VEIE9GIFRIRSBQ
T1NTSUJJTElUWSBPRiBTVUNIIERBTUFHRS4KZGlmZiAtLWdpdCBhL3BjLWJpb3MvbWVzb24uYnVp
bGQgYi9wYy1iaW9zL21lc29uLmJ1aWxkCmluZGV4IDA1Y2IyZDQwZDljLi5lYmMzOWViZmQ5OSAx
MDA2NDQKLS0tIGEvcGMtYmlvcy9tZXNvbi5idWlsZAorKysgYi9wYy1iaW9zL21lc29uLmJ1aWxk
CkBAIC03NSw2ICs3NSwxMiBAQCBibG9icyA9IFsKICAgJ2hwcGEtZmlybXdhcmU2NC5pbWcnLAog
ICAnaGV4YWdvbl9ib290ZXJfcWNzNjQ5MF9jZHNwJywKICAgJ2hleGFnb25fbG9hZGxpbnV4X3Fj
czY0OTBfY2RzcCcsCisgICdoZXhhZ29uX21pbml2bV9xY3M2NDkwX2Nkc3AnLAorICAnaGV4YWdv
bl9taW5pdm1fc204OTc1X25zcCcsCisgICdoZXhhZ29uX21pbml2bV9zYTg3NzVwX2Nkc3AnLAor
ICAnaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNwMCcsCisgICdoZXhhZ29uX21pbml2bV9zYTg3
OTdwX25zcDAnLAorICAnaGV4YWdvbl9taW5pdm1fc2ltJywKICAgJ2hleGFnb25fYm9vdGVyX3Nt
ODk3NV9uc3AnLAogICAnaGV4YWdvbl9sb2FkbGludXhfc204OTc1X25zcCcsCiAgICdoZXhhZ29u
X2Jvb3Rlcl9zYTg3NzVwX2Nkc3AnLApAQCAtODQsNiArOTAsNyBAQCBibG9icyA9IFsKICAgJ2hl
eGFnb25fYm9vdGVyX3NhODc5N3BfbnNwMCcsCiAgICdoZXhhZ29uX2xvYWRsaW51eF9zYTg3OTdw
X25zcDAnLAogICAnaGV4YWdvbi1oeXBlcnZpc29yLWxpY2Vuc2UudHh0JywKKyAgJ2hleGFnb24t
bWluaXZtLWxpY2Vuc2UudHh0JywKICAgJ29wZW5zYmktcmlzY3YzMi1nZW5lcmljLWZ3X2R5bmFt
aWMuYmluJywKICAgJ29wZW5zYmktcmlzY3Y2NC1nZW5lcmljLWZ3X2R5bmFtaWMuYmluJywKICAg
J25wY203eHhfYm9vdHJvbS5iaW4nLAotLSAKMi4zNC4xCgo=

