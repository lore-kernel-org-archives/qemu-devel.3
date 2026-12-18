Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE640606A339
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ksgcZD9C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BxwUmnGK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeNgs-00039K-2t; Thu, 17 Dec 2026 21:27:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgp-00038o-IU
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgn-0003XG-PG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:23 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHNttm63642980
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dZaUYAQuUE/Ev/EYBEQ8LR3iBuG7PMpavgXw7esAW9c=; b=ksgcZD9CkTVEIQZ9
 7bunZxso3WciVAkIy/w5AHv1mH/m6Eoylq8gJ217pDduLr1Lm7F/ycfg6ZqkZ3pP
 oQCvfdHRZXxlrObxib4L8/F+iKMgwqMr7qYQDK5/xM8m2PNe465AK3Qym8JvG+QA
 a8CDfp7QPW8fe0i91rHksPmmFeJJJgiXKXuwNpzbe+z2nm6Lx82v6SB/VgF5Vs4e
 5Qd9Gd5IeZ0tfUBWS4XhJCmSc2BpMt2JnT2nRDw/e0wIy35ZfGCE8QMEElGEkXnb
 snBYRRn1kqHtOUQ17N7D60t/gNez2JsKtldfFr+OFBdJ+KdiAy/OAwhR5md5ks0x
 lboSKg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9d6d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:20 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d6036854so4026401c88.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 18:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797560840; x=1798165640; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dZaUYAQuUE/Ev/EYBEQ8LR3iBuG7PMpavgXw7esAW9c=;
 b=BxwUmnGKhziCFhH+X+nHFZhq4pr/GV2BY5gY7tRaAsU2yV/dRBeq3HITXtlhmAghu+
 ui20RJ+aBdwMaXVb6fVVjDgmCaKGQOJyIKVSQ/0EFXU3/XPCJrg1E8Dc+kf7CiqwjC3J
 pWzn6EM0tTUFFsaaz/ZXPYjYU67a4uhXldxkhhl0o414fEqyZMxqiUKeYy547iI9N0eH
 gAsJzEJdbCoVYoChmidql9aI/QeAn2P37HPvnUaTv2mjSfwBpYRoppber73/3tfRoHDY
 SjNugWc75ryjr4uIWcmp/ZoxfCX0WNJ/7LM83Tt+iPpfTgUh/KgZUvLQ5AhRlui4i/j7
 EzrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797560840; x=1798165640;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dZaUYAQuUE/Ev/EYBEQ8LR3iBuG7PMpavgXw7esAW9c=;
 b=o1f8o+m7Je7SJ93s653Al+s6vYIE7V4A+egbsvmS1uHvTFNoBFgu4AoRJFwq1WBhI9
 zMJmQ2Z2K020khcPlJLRNH3kzf12lRMt+W7GWNaVOsy3S9rgdARqv3AnVKzCeHDXY96K
 or/tphX/x8BZPxp/H1J97c5kZiQTYpJivsyOdGnpo+qnJtsHL8tYGyYxrMCGaxOhOupl
 nf04mO0TIeDMfJo+kxKyRRSHjgutlPbLRb+Fot7TteOJIp2Nv5dW0Hat5Rq0RY4EbSpK
 2vf8lShOHksAvdKWCQFbRIc1MpuHMXhVR02c7VHrJAACZvS6Gj2Xqai/E1wXP6j/nhKd
 xtkw==
X-Gm-Message-State: AB4q+uHNzVDdGd+1AXphwakaPd/UnUmbXY4YrPBegz3fqG6QAQw2qW02
 5TKZ1Bw9BZXsqzsThpA7jrCLhewtZdbYy9M1haKaP11IRRCeXuc2KKXwajANlUs/Ns0S4jdUcJg
 phuKbMepkZTDYLKBWzJeiBVPJugfEQSbrnMP+9RO9zbAQr05xpsgJJcu+eNZdtUdPLw==
X-Gm-Gg: AZFdTZexMirW9RebxH3ZwXvW35uozODVMqQm9l3dVbnYEekKrCFmb1jODmvDfH3vyKL
 UjTkyXFKLvO4kXUHKjoJIMN/FncJR/YGYYBhm/7X/Tqz5G57Qf1Bb4s9+rw13piSlRqpVbkgr24
 jNNqXVs6vT24rOE1GwtspAIvrLCQ+ZLz+VGXgJQaQfO15E3g46nBMCB/4g+VnkHnHJw8Wwg6Drc
 ta5isDTVEcjMfik/8Iy/IiE7HH+vUe9EcjnRhJmU0QNz/OZG1n/Ku6W8r7kg1cebTI8vORNAMmA
 KSyb8irA7K0Gcwl84Uunp/ycq3kh4n/hP+ja0lahSer6jh6RIAIQRwQgdFlyFqG3HLzNWWboyLg
 fzNU3GRzXO+WMn8SISjhkgzNPBH4CUQgrUElWP6OdtAms6JwJ9oRnJjgLdgQ16Kzgcp/kQm37Y2
 2vUHtnHOlUDFQpnO98kuJYDlJFvTDO0J+U
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id
 5a478bee46e88-38a7262b5bbmr5044516eec.27.1797560839723; 
 Thu, 17 Dec 2026 18:27:19 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id
 5a478bee46e88-38a7262b5bbmr5044485eec.27.1797560839196; 
 Thu, 17 Dec 2026 18:27:19 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a684182a8sm11221566eec.25.2026.12.17.18.27.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 18:27:18 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, philmd@oss.qualcomm.com,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
Subject: [PATCH 05/12] hw/char/qup-geni-uart: add UART loopback
Date: Thu, 17 Dec 2026 18:27:00 -0800
Message-Id: <20261218022707.3571607-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfXx9uyugneKQaA
 bcQ4LkNwK1AVTqdiDYZ+qQ2QNKeRn5hPBAVaUzlmF3dyiHLXZyRIhr8EHVvffHwbYF9BTQ+pS6h
 zdSLDJb8LcIN0wyWCs9FbdkynGAwPfDj5dkOuFAkUvpXNHfjVhoPgpmenHH514GgwYBQlJ+9nKR
 a0vg9CO49hCTO46MvF/gM1RWvWrHgKuCabtTzsUbveESG9TjpXVg5PC7rAu/9ogBS1F21jfLTxp
 ioXBHQzZEomPVLJspMZOQXyVOEkOpbLDXbaNw/8gTO59nUf0xjzTA1BCfvyMPdeuSvyb/uQ8GBd
 YEXkf0JfIy07J+iq0LVuTXxxVVE0B8PAKlkgYC7AA0c1TJeE4ACAnM0pUvCATsxo8DLSQoGsEoH
 4CD4qg9pw9cukZCjWcvchMB8twQrmpGpAoSWab4+VZQAw81iXGaHAcwTnXOX7XydXc/99S05gwG
 th/wLx5Z9v0DcAKHFGw==
X-Proofpoint-ORIG-GUID: FCEvJs_ap1t9qoMSGQ4MPTp9apgcMyC4
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b249a08 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=np5DOvwkrdjGvP4ZuHYA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfXwXIZmrzIttbc
 bmVZCH+5H3ayUQwY46ms9lJdImyUMDMg5B5khrLA5+odu6SxE0ajNxMOScU59xjLi5/pvwbgS2i
 /v3Kd72oiMJMQOPP4II3cC08WMbvjIc=
X-Proofpoint-GUID: FCEvJs_ap1t9qoMSGQ4MPTp9apgcMyC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180009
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgot
LS0KIGluY2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS1pbnRlcm5hbC5oIHwgIDEgKwogaHcvY2hh
ci9xdXAtZ2VuaS11YXJ0LmMgICAgICAgICAgICAgICAgfCAzMCArKysrKysrKysrKysrKysrKysr
KysrKysrLQogMiBmaWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ody9taXNjL3F1cC1nZW5pLXNlLWludGVybmFsLmggYi9p
bmNsdWRlL2h3L21pc2MvcXVwLWdlbmktc2UtaW50ZXJuYWwuaAppbmRleCA2ZDBmZDhlMDczZC4u
YmQ2YjAzZTJmMTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS1pbnRl
cm5hbC5oCisrKyBiL2luY2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS1pbnRlcm5hbC5oCkBAIC0x
MzIsNiArMTMyLDcgQEAgdHlwZWRlZiBzdHJ1Y3QgUXVwR2VuaVVhcnRSZWdzIHsKICAgICB1aW50
MzJfdCByeF9zdGFsZV9jbnQ7CiAgICAgdWludDMyX3QgdHhfcGFyaXR5X2NmZzsKICAgICB1aW50
MzJfdCByeF9wYXJpdHlfY2ZnOworICAgIHVpbnQzMl90IGxvb3BiYWNrX2NmZzsKICAgICB1aW50
MzJfdCBpb19tYWNyb19jdHJsOwogICAgIHVpbnQzMl90IG1hbnVhbF9yZnI7CiAgICAgdWludDMy
X3QgdHhfdHJhbnNfbGVuOwpkaWZmIC0tZ2l0IGEvaHcvY2hhci9xdXAtZ2VuaS11YXJ0LmMgYi9o
dy9jaGFyL3F1cC1nZW5pLXVhcnQuYwppbmRleCAyN2RiYTcxYzNiMS4uZGE1ZWMxZDkzZDIgMTAw
NjQ0Ci0tLSBhL2h3L2NoYXIvcXVwLWdlbmktdWFydC5jCisrKyBiL2h3L2NoYXIvcXVwLWdlbmkt
dWFydC5jCkBAIC0xMiw2ICsxMiw3IEBACiAjaW5jbHVkZSAiaHcvbWlzYy9xdXAtZ2VuaS1zZS1p
bnRlcm5hbC5oIgogCiAvKiBVQVJUIHNwZWNpZmljIHJlZ2lzdGVycyAqLworI2RlZmluZSBTRV9V
QVJUX0xPT1BCQUNLX0NGRyAgICAgICAgICAgIDB4MjJjCiAjZGVmaW5lIFNFX1VBUlRfSU9fTUFD
Uk9fQ1RSTCAgICAgICAgICAgMHgyNDAKICNkZWZpbmUgU0VfVUFSVF9UWF9UUkFOU19DRkcgICAg
ICAgICAgICAweDI1YwogI2RlZmluZSBTRV9VQVJUX1RYX1dPUkRfTEVOICAgICAgICAgICAgIDB4
MjY4CkBAIC0yMjQsNiArMjI1LDkgQEAgc3RhdGljIGJvb2wgcXVwX3VhcnRfcmVhZChRdXBHZW5p
U2VTdGF0ZSAqcywgaHdhZGRyIG9mZnNldCwgdWludDMyX3QgKnZhbHVlKQogICAgIGNhc2UgU0Vf
VUFSVF9UWF9UUkFOU19MRU46CiAgICAgICAgICp2YWx1ZSA9IHUtPnR4X3RyYW5zX2xlbjsKICAg
ICAgICAgYnJlYWs7CisgICAgY2FzZSBTRV9VQVJUX0xPT1BCQUNLX0NGRzoKKyAgICAgICAgKnZh
bHVlID0gdS0+bG9vcGJhY2tfY2ZnOworICAgICAgICBicmVhazsKICAgICBjYXNlIFNFX1VBUlRf
SU9fTUFDUk9fQ1RSTDoKICAgICAgICAgKnZhbHVlID0gdS0+aW9fbWFjcm9fY3RybDsKICAgICAg
ICAgYnJlYWs7CkBAIC0yNjgsNiArMjcyLDkgQEAgc3RhdGljIGJvb2wgcXVwX3VhcnRfd3JpdGUo
UXVwR2VuaVNlU3RhdGUgKnMsIGh3YWRkciBvZmZzZXQsIHVpbnQzMl90IHZhbHVlKQogICAgIGNh
c2UgU0VfVUFSVF9UWF9UUkFOU19MRU46CiAgICAgICAgIHUtPnR4X3RyYW5zX2xlbiA9IHZhbHVl
OwogICAgICAgICBicmVhazsKKyAgICBjYXNlIFNFX1VBUlRfTE9PUEJBQ0tfQ0ZHOgorICAgICAg
ICB1LT5sb29wYmFja19jZmcgPSB2YWx1ZTsKKyAgICAgICAgYnJlYWs7CiAgICAgY2FzZSBTRV9V
QVJUX0lPX01BQ1JPX0NUUkw6CiAgICAgICAgIHUtPmlvX21hY3JvX2N0cmwgPSB2YWx1ZTsKICAg
ICAgICAgYnJlYWs7CkBAIC0zMzIsNyArMzM5LDIyIEBAIHN0YXRpYyB2b2lkIHF1cF91YXJ0X3R4
X2ZpZm9fd3JpdGUoUXVwR2VuaVNlU3RhdGUgKnMsIHVpbnQzMl90IHdvcmQpCiAKICAgICBzdGxf
bGVfcCh0eF9kYXRhLCB3b3JkKTsKICAgICBsZW4gPSBNSU4odS0+dHhfcmVtYWluaW5nLCBCWVRF
U19QRVJfRklGT19XT1JEKTsKLSAgICBxdXBfdHhfc2VuZChzLCB0eF9kYXRhLCBsZW4pOworICAg
IGlmICh1LT5sb29wYmFja19jZmcgJiAxKSB7CisgICAgICAgIGJvb2wgcHVzaGVkID0gZmFsc2U7
CisKKyAgICAgICAgZm9yICh1aW50MzJfdCBpID0gMDsgaSA8IGxlbiAmJiB1LT5yeF9lbmFibGVk
OyBpKyspIHsKKyAgICAgICAgICAgIGlmICghcXVwX2dlbmlfc2VfcnhfcHVzaF9ieXRlKHIsIHR4
X2RhdGFbaV0pKSB7CisgICAgICAgICAgICAgICAgci0+Z2VuaV9zX2lycV9zdGF0dXMgfD0gU19S
WF9GSUZPX1dSX0VSUjsKKyAgICAgICAgICAgICAgICBicmVhazsKKyAgICAgICAgICAgIH0KKyAg
ICAgICAgICAgIHB1c2hlZCA9IHRydWU7CisgICAgICAgIH0KKyAgICAgICAgaWYgKHB1c2hlZCkg
eworICAgICAgICAgICAgcXVwX3J4X2RhdGFfcHVzaGVkKHIpOworICAgICAgICB9CisgICAgfSBl
bHNlIHsKKyAgICAgICAgcXVwX3R4X3NlbmQocywgdHhfZGF0YSwgbGVuKTsKKyAgICB9CiAgICAg
dS0+dHhfcmVtYWluaW5nIC09IGxlbjsKICAgICBxdXBfdWFydF9sYXRjaF9pcnFzKHMpOwogICAg
IGlmICh1LT50eF9yZW1haW5pbmcgPT0gMCkgewpAQCAtMzk2LDYgKzQxOCw5IEBAIHN0YXRpYyBp
bnQgcXVwX2Nhbl9yZWNlaXZlKHZvaWQgKm9wYXF1ZSkKICAgICBRdXBHZW5pU2VTdGF0ZSAqcyA9
IG9wYXF1ZTsKICAgICBRdXBHZW5pU2VSZWdzICpyID0gJnMtPnJlZ3M7CiAKKyAgICBpZiAocy0+
dWFydC5yZWdzLmxvb3BiYWNrX2NmZyAmIDEpIHsKKyAgICAgICAgcmV0dXJuIDA7CisgICAgfQog
ICAgIGlmICghcy0+dWFydC5yZWdzLnJ4X2VuYWJsZWQpIHsKICAgICAgICAgcmV0dXJuIDA7CiAg
ICAgfQpAQCAtNDEyLDYgKzQzNyw5IEBAIHN0YXRpYyB2b2lkIHF1cF9yZWNlaXZlKHZvaWQgKm9w
YXF1ZSwgY29uc3QgdWludDhfdCAqYnVmLCBpbnQgc2l6ZSkKICAgICBpZiAoIXMtPnVhcnQucmVn
cy5yeF9lbmFibGVkKSB7CiAgICAgICAgIHJldHVybjsKICAgICB9CisgICAgaWYgKHMtPnVhcnQu
cmVncy5sb29wYmFja19jZmcgJiAxKSB7CisgICAgICAgIHJldHVybjsKKyAgICB9CiAKICAgICBm
b3IgKGludCBpID0gMDsgaSA8IHNpemU7IGkrKykgewogICAgICAgICBpZiAoIXF1cF9nZW5pX3Nl
X3J4X3B1c2hfYnl0ZShyLCBidWZbaV0pKSB7Ci0tIAoyLjM0LjEKCg==

