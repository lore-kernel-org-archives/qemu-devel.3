Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1CD606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmGEZOns;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVptZu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuda-0005vu-50; Wed, 02 Dec 2026 19:25:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudX-0005vD-Tb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudW-0005lC-0K
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:23 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306LwU1791658
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=; b=MmGEZOnsR/nTySVY
 3ercpRoA/Ns6gfel1yuuT9RprZUTJ/eFQ4fVBXcB9uoXxy+4uWa9HUIED5hNjZfT
 fktucWR9AYEyWbZCQ2bq8a+IpjZ1uVkDku368ud2t4A9zhVUj8TaHFiDbVDGUubI
 KnzP2tJi1wwcnwt3XX8HjXHbj+Hy8+w/nR0dOsHRFfnB+v3cVOMWrMoTAEkzfELk
 ZCn2ycptVikghoFmToUSBz45zjIXidsrVyBFGyQTaB1TWtCcttqPqXtPmRoF7ksL
 pWck+dHiXG2PsiaejdmpilmI8DmdDvgbfMMvCeegi2Joq/LOhmpOZC59f3ewZ8Tn
 qolVnA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypab12-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so482901eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257520; x=1796862320; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=;
 b=c1pVptZuUVzlzndaCDLeFibKOhm7U1MkaeRmIRI69Tk25bqmpTHjhbOzEupxWbFP1j
 fGflGi/GWg6syvqP06xsIUPiCGleDnv6QUDl7Zzmdg4+IfeshXIPbc2IvsGCg01j421L
 vRwxClc2Mtsy4uVDLZG8jYmgebshqQKXeCVHP1EHlb+dYmjH/5NuMfDy0sZN5sLZKfok
 cv4wnoPf2NbF4i9tUnMEupm/ZCVM8PqXkGXbzw4zu30ZBLq1Fngt7I2iP9amEFMNO079
 IJ7Ha0Hl6JDrIc0W1pcUD4R66PZHprvrf/DYNzIUd41HEyxq8ACsjN/upaSob8i3KCx8
 LkaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257520; x=1796862320;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H4DAurKt5k3sHe0szYILs2HpsY7BEMdOkDqJQ0qqW7E=;
 b=xezLvdsCOl/ZsDlpQEvNVXiSIswkOKYuw2bLZDSNBLmI6TAcpW6xeDjoHgBL+EpAYM
 5YmP+3sUN0r9YvltrfMjgSxVkl1bJpTUe6OGUGbFr83nTpVaOG8VnwuTT+70ZcCzENfN
 bPHS2I0Cbh9xsHe9qbmCD7gWJ/AbC7jI9PmEgGZCuyNEH3VESJgRVkrhaeu65zcUSIuW
 W8PkFKc9v+r8B0uDWG7jruaGLvu+SIBd89w4zstRjnl9ldh9bpnxCSwWAJgPPdxa8+Y3
 4FUPgZTVzUV6XYYS4RqWKnff/+sWcRCchSbO2WEiYL6gWiOpzclDvmB4tWO8Y3QE6kAh
 +mHA==
X-Gm-Message-State: APuU4Z9Msj1rTg4xmLF3k3821QxR4Vj0gabe4ktsqPHC6eing9eRHGXE
 3m99eUn7vs4wFtYRNRmcBy3+SRZGhNt/0tzcX3YW3IoCFfnqkfvtlBrthYFHFc1DfAvlZYZfzRM
 UzkD/mEDmIky9ny8cyu/+mizBdvycxLxwqawW/NPc80Sz5lRAahAwWMsEaDhVxJwG9g==
X-Gm-Gg: AZFdTZfQ46yNIO0lvWpCU39vCY5e/40Go9BEpLoBYJAd0ckhDImKyZBDZd2n158LCFq
 OpwvfAtb91Vm9WF/hTkMtHf3KkfqsZbmnjp+1KUsYw+E1C6L84Om0M5mHLVfP/YOUJcX6E27sM/
 x8blZXNNsA0rm6x6Tosa3P5+aob1ciJz20GqmXD82O+YzfTSSh+m7t+F58MSE4l3uL3bJt8jk9b
 eyDHpOSGiN2SHzlhR7tydHIWTvExlJZvg1vXB/ueJ/J9VospYs89cLGRmc0UdnsWZRHES/db1+e
 KSDodUmmjwqgokSokVgI/UPq0jkV9ZTnX86XiS+zFWyaS73RAJDOif9EpvCUNsFM8ELAfz8/yDO
 UHVS7IZrOou/unjB4Dm2tNxVjytqJGa2KH7VlozbFm1sXG4NUHUehuo6/9fIPM5HJP2gekPQCzr
 FBEXIcyUKuROxN+PjLuPxWgA==
X-Received: by 2002:a05:693c:65d2:b0:386:a416:6c91 with SMTP id
 5a478bee46e88-38742db4726mr402723eec.20.1796257519527; 
 Wed, 02 Dec 2026 16:25:19 -0800 (PST)
X-Received: by 2002:a05:693c:65d2:b0:386:a416:6c91 with SMTP id
 5a478bee46e88-38742db4726mr402696eec.20.1796257518543; 
 Wed, 02 Dec 2026 16:25:18 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:17 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 3/6] pc-bios: install and document the minivm
 firmware
Date: Wed,  2 Dec 2026 16:25:10 -0800
Message-Id: <20261203002513.2619922-4-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
References: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX693fy5NzT5Gh
 GW7SdT1QIUQuv9osTRPgutHRijzyPqFma5KFCpbUa/E6LG/AoBjUj2G1xpG2Yf9kk1YA7Rq9Vrn
 qKHwF8LOdyqyXHDodOo7txcF8kVeImM=
X-Proofpoint-GUID: RV3vkXnbwxl6TtIGWdUHcfaEExQu5u32
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10b6f1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=hXv5TYjIVEqEmmmGEeEA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: RV3vkXnbwxl6TtIGWdUHcfaEExQu5u32
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfXxYME4KVvkDNu
 S50Wbes754uEWncP8KkENJ06du5a/KkXaNE8SAIoOOiFm0WrHFj+w061cTFxDhoOXsDygXqnHhW
 MbpXLVqFjUPmtDfayQh3eg+Qy4Yhcxe6RjEnqHzcNNHFEhLSJ6GhpCIcUk6F2JD84n5/uWSScrt
 9RY6ofBVOpDpU04kUYx4LG1DjVebSE8ih9bVCY7n39KKWzmOGjYgeSTY5OMzrFltVyNYTlM3KUO
 4XlAtnF8DbMpXJ3BqAJNM+8f/FD8aObQG1u3fgvrPJT+FVvTro1tzXLWCoSJyOQNu2grj9x538w
 h1gDaAAurftWjNHu++IVYgIvQotVl3qHmLmtGtPUnaonKK7oau5HoGguCMM4ngKUykzoClzZLMa
 EY50vmzeUJHBZqrLc8q4J3nbrZn/aDAUr7+855nV0mrZLJCNtjLKtg8LQ/IzQjRhww/7GmZ+hJd
 XCPR5zoYDvds6LfgZ1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030001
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

UmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxj
b21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNv
bW0uY29tPgotLS0KIHBjLWJpb3MvUkVBRE1FICAgICAgICAgICAgICAgICAgICAgfCAgNCArKysr
CiBwYy1iaW9zL2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0IHwgMzAgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrCiBwYy1iaW9zL21lc29uLmJ1aWxkICAgICAgICAgICAgICAgIHwgIDcg
KysrKysrKwogMyBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAx
MDA2NDQgcGMtYmlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dAoKZGlmZiAtLWdpdCBhL3Bj
LWJpb3MvUkVBRE1FIGIvcGMtYmlvcy9SRUFETUUKaW5kZXggNjYxZmVkZGYzYWMuLjE1Y2MxMTZj
Y2ZhIDEwMDY0NAotLS0gYS9wYy1iaW9zL1JFQURNRQorKysgYi9wYy1iaW9zL1JFQURNRQpAQCAt
OCw2ICs4LDEwIEBACiAgIHZpYSAibWFrZSAtQyByb21zIGhleGFnb24tPG1hY2hpbmU+Ii4gIEgy
IGlzIGRpc3RyaWJ1dGVkIHVuZGVyIHRoZSB0ZXJtcwogICBnaXZlbiBpbiAiaGV4YWdvbi1oeXBl
cnZpc29yLWxpY2Vuc2UudHh0Ii4KIAorLSBoZXhhZ29uX21pbml2bV88bWFjaGluZT4gYXJlIG1p
bml2bSwgYSBIZXhhZ29uIFZpcnR1YWwgTWFjaGluZSBtb25pdG9yLgorICAoc3JjIGh0dHBzOi8v
Z2l0bGFiLmNvbS9xZW11LXByb2plY3QvaGV4YWdvbk1WTSkuCisgIG1pbml2bSBpcyBkaXN0cmli
dXRlZCB1bmRlciB0aGUgdGVybXMgaW4gImhleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0Ii4KKwog
LSBUaGUgVkdBIEJJT1MgYW5kIHRoZSBDaXJydXMgVkdBIEJJT1MgY29tZSBmcm9tIHRoZSBMR1BM
IFZHQSBiaW9zCiAgIHByb2plY3QgKGh0dHA6Ly93d3cubm9uZ251Lm9yZy92Z2FiaW9zLykuCiAK
ZGlmZiAtLWdpdCBhL3BjLWJpb3MvaGV4YWdvbi1taW5pdm0tbGljZW5zZS50eHQgYi9wYy1iaW9z
L2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAw
MDAwMDAwMDAwLi4xNWJlYTE0MjA1ZQotLS0gL2Rldi9udWxsCisrKyBiL3BjLWJpb3MvaGV4YWdv
bi1taW5pdm0tbGljZW5zZS50eHQKQEAgLTAsMCArMSwzMCBAQAorCitDb3B5cmlnaHQgKGMpIDIw
MTMsIFRoZSBMaW51eCBGb3VuZGF0aW9uLiBBbGwgcmlnaHRzIHJlc2VydmVkLgorCitSZWRpc3Ry
aWJ1dGlvbiBhbmQgdXNlIGluIHNvdXJjZSBhbmQgYmluYXJ5IGZvcm1zLCB3aXRoIG9yIHdpdGhv
dXQKK21vZGlmaWNhdGlvbiwgYXJlIHBlcm1pdHRlZCAoc3ViamVjdCB0byB0aGUgbGltaXRhdGlv
bnMgaW4gdGhlCitkaXNjbGFpbWVyIGJlbG93KSBwcm92aWRlZCB0aGF0IHRoZSBmb2xsb3dpbmcg
Y29uZGl0aW9ucyBhcmUgbWV0OgorCisgICAgKiBSZWRpc3RyaWJ1dGlvbnMgb2Ygc291cmNlIGNv
ZGUgbXVzdCByZXRhaW4gdGhlIGFib3ZlIGNvcHlyaWdodAorICAgICAgbm90aWNlLCB0aGlzIGxp
c3Qgb2YgY29uZGl0aW9ucyBhbmQgdGhlIGZvbGxvd2luZyBkaXNjbGFpbWVyLgorICAgICogUmVk
aXN0cmlidXRpb25zIGluIGJpbmFyeSBmb3JtIG11c3QgcmVwcm9kdWNlIHRoZSBhYm92ZSBjb3B5
cmlnaHQKKyAgICAgIG5vdGljZSwgdGhpcyBsaXN0IG9mIGNvbmRpdGlvbnMgYW5kIHRoZSBmb2xs
b3dpbmcgZGlzY2xhaW1lciBpbiB0aGUKKyAgICAgIGRvY3VtZW50YXRpb24gYW5kL29yIG90aGVy
IG1hdGVyaWFscyBwcm92aWRlZCB3aXRoIHRoZQorICAgICAgZGlzdHJpYnV0aW9uLgorICAgICog
TmVpdGhlciB0aGUgbmFtZSBvZiB0aGUgTGludXggRm91bmRhdGlvbiBub3IgdGhlIG5hbWVzIG9m
IGl0cworICAgICAgY29udHJpYnV0b3JzIG1heSBiZSB1c2VkIHRvIGVuZG9yc2Ugb3IgcHJvbW90
ZSBwcm9kdWN0cyBkZXJpdmVkCisgICAgICBmcm9tIHRoaXMgc29mdHdhcmUgd2l0aG91dCBzcGVj
aWZpYyBwcmlvciB3cml0dGVuIHBlcm1pc3Npb24uCisKK05PIEVYUFJFU1MgT1IgSU1QTElFRCBM
SUNFTlNFUyBUTyBBTlkgUEFSVFknUyBQQVRFTlQgUklHSFRTIEFSRQorR1JBTlRFRCBCWSBUSElT
IExJQ0VOU0UuICBUSElTIFNPRlRXQVJFIElTIFBST1ZJREVEIEJZIFRIRSBDT1BZUklHSFQKK0hP
TERFUlMgQU5EIENPTlRSSUJVVE9SUyAiQVMgSVMiIEFORCBBTlkgRVhQUkVTUyBPUiBJTVBMSUVE
CitXQVJSQU5USUVTLCBJTkNMVURJTkcsIEJVVCBOT1QgTElNSVRFRCBUTywgVEhFIElNUExJRUQg
V0FSUkFOVElFUyBPRgorTUVSQ0hBTlRBQklMSVRZIEFORCBGSVRORVNTIEZPUiBBIFBBUlRJQ1VM
QVIgUFVSUE9TRSBBUkUKK0RJU0NMQUlNRUQuIElOIE5PIEVWRU5UIFNIQUxMIFRIRSBDT1BZUklH
SFQgT1dORVIgT1IgQ09OVFJJQlVUT1JTIEJFCitMSUFCTEUgRk9SIEFOWSBESVJFQ1QsIElORElS
RUNULCBJTkNJREVOVEFMLCBTUEVDSUFMLCBFWEVNUExBUlksIE9SCitDT05TRVFVRU5USUFMIERB
TUFHRVMgKElOQ0xVRElORywgQlVUIE5PVCBMSU1JVEVEIFRPLCBQUk9DVVJFTUVOVCBPRgorU1VC
U1RJVFVURSBHT09EUyBPUiBTRVJWSUNFUzsgTE9TUyBPRiBVU0UsIERBVEEsIE9SIFBST0ZJVFM7
IE9SCitCVVNJTkVTUyBJTlRFUlJVUFRJT04pIEhPV0VWRVIgQ0FVU0VEIEFORCBPTiBBTlkgVEhF
T1JZIE9GIExJQUJJTElUWSwKK1dIRVRIRVIgSU4gQ09OVFJBQ1QsIFNUUklDVCBMSUFCSUxJVFks
IE9SIFRPUlQgKElOQ0xVRElORyBORUdMSUdFTkNFCitPUiBPVEhFUldJU0UpIEFSSVNJTkcgSU4g
QU5ZIFdBWSBPVVQgT0YgVEhFIFVTRSBPRiBUSElTIFNPRlRXQVJFLCBFVkVOCitJRiBBRFZJU0VE
IE9GIFRIRSBQT1NTSUJJTElUWSBPRiBTVUNIIERBTUFHRS4KZGlmZiAtLWdpdCBhL3BjLWJpb3Mv
bWVzb24uYnVpbGQgYi9wYy1iaW9zL21lc29uLmJ1aWxkCmluZGV4IDA1Y2IyZDQwZDljLi5lYmMz
OWViZmQ5OSAxMDA2NDQKLS0tIGEvcGMtYmlvcy9tZXNvbi5idWlsZAorKysgYi9wYy1iaW9zL21l
c29uLmJ1aWxkCkBAIC03NSw2ICs3NSwxMiBAQCBibG9icyA9IFsKICAgJ2hwcGEtZmlybXdhcmU2
NC5pbWcnLAogICAnaGV4YWdvbl9ib290ZXJfcWNzNjQ5MF9jZHNwJywKICAgJ2hleGFnb25fbG9h
ZGxpbnV4X3FjczY0OTBfY2RzcCcsCisgICdoZXhhZ29uX21pbml2bV9xY3M2NDkwX2Nkc3AnLAor
ICAnaGV4YWdvbl9taW5pdm1fc204OTc1X25zcCcsCisgICdoZXhhZ29uX21pbml2bV9zYTg3NzVw
X2Nkc3AnLAorICAnaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNwMCcsCisgICdoZXhhZ29uX21p
bml2bV9zYTg3OTdwX25zcDAnLAorICAnaGV4YWdvbl9taW5pdm1fc2ltJywKICAgJ2hleGFnb25f
Ym9vdGVyX3NtODk3NV9uc3AnLAogICAnaGV4YWdvbl9sb2FkbGludXhfc204OTc1X25zcCcsCiAg
ICdoZXhhZ29uX2Jvb3Rlcl9zYTg3NzVwX2Nkc3AnLApAQCAtODQsNiArOTAsNyBAQCBibG9icyA9
IFsKICAgJ2hleGFnb25fYm9vdGVyX3NhODc5N3BfbnNwMCcsCiAgICdoZXhhZ29uX2xvYWRsaW51
eF9zYTg3OTdwX25zcDAnLAogICAnaGV4YWdvbi1oeXBlcnZpc29yLWxpY2Vuc2UudHh0JywKKyAg
J2hleGFnb24tbWluaXZtLWxpY2Vuc2UudHh0JywKICAgJ29wZW5zYmktcmlzY3YzMi1nZW5lcmlj
LWZ3X2R5bmFtaWMuYmluJywKICAgJ29wZW5zYmktcmlzY3Y2NC1nZW5lcmljLWZ3X2R5bmFtaWMu
YmluJywKICAgJ25wY203eHhfYm9vdHJvbS5iaW4nLAotLSAKMi4zNC4xCgo=

