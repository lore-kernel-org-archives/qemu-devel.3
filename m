Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39720606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmNmcTSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMRBpcsf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67h-0002Zq-QY; Mon, 30 Nov 2026 13:29:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67L-0002MJ-TI
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67J-0006My-Vu
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:47 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmMKW3726294
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2vfcBLAHiKKCrKN6R0am89M9MJrwyor/V/tZZzUfKQU=; b=kmNmcTSLN53AxSam
 9ssIzt97gK8sDATQPMgH6hH8FjaaNFsv3Ud9S83fmkwdZm1vNpBq5sorOkd10tmm
 b/Q9qrzq0KAy1qyj2C+mQ//FCBGHWSixNPBRhJQ2HIu5bwATCOZLUgJDaE7o74Bk
 7TsGXsq2S48+WaanTac8sM/K5Uk45eUbMs4osPXFQCUUAnt/XaJB9cJQ8IaICx93
 cCGG38zselslHVE7FZo6Q7H5Y0PNG7kU5UDvnXA7kNkcVZF3YYG1qWMo2AvO0q2S
 nqC8SKSGLkMLon6/BAs5vN0XWWdGypXRNKzu7ksTPxhI0jHYfd3iFaPBaluSgkHt
 AYseQg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud9kwm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:44 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b592e9841bso8355409c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063323; x=1796668123; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2vfcBLAHiKKCrKN6R0am89M9MJrwyor/V/tZZzUfKQU=;
 b=dMRBpcsfjWAIiPf0LOFHBRXfbJedWjHwOEuniV0IGQuBMSgbgc3R5lyXgjmuJ9/yhV
 wg0DRBhThyV78K1Cdr1kh0iDn3+miMnF1tytUzwFaIeiiotwwASWWgIOO+lvnBMCMV/K
 UKVWuOjh8zQAjY9mKgWUa33unC2OPxvDEf+X+GeYPO3bojpSBFZzvLfxc2gnZPrBt6k6
 KZtnPgaLCmQo7inFQmbhHmpZ+Nj1Go0wYc9yBZrSLUX6QHTC/L0QAk38iDM+iiM5N6Us
 wougjIKzzyiWchkgwIMPNx5z/Jm4gFv+Khtf7Z2oge28U0Cx+hL89oe7IxuF4ybyyOml
 QbqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063323; x=1796668123;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2vfcBLAHiKKCrKN6R0am89M9MJrwyor/V/tZZzUfKQU=;
 b=bGHa+/7lhiQ7jM5/XjmUul5g++ByZi/FOHoKzsGTVmFFYdPvnszciy9JzyAHOee7CO
 +kjmE0493K9kfF90PyADmiUK+ZEQni+A9VLq18O1PN8KJMiq6Z7gs6i06sbz5kBbfSAq
 arw509KTzQHhC+GqtKZdD5JbC1RdvbvGCzu5dFJYYVa0dJvZbs1qBW3QjkxaoSr6m9il
 QGAcswwrowYxWhZDNaxbPmQ+9PZ2V4EBsiHS+KeJ1D/KrG+Vt/LdfINDRf4CPDItz05Q
 S9CpQKk2CnRrjZo0QSUdFguisygHJia73Ck1PNbutD+55u5CpI7PzPkHwodZlHIV45eN
 FqKw==
X-Gm-Message-State: APuU4Z82B2ZXHTpxqTZdHSyATtXe+OCJmV6JOIBoBUwk0iOYKmxz6xzW
 ZOkR7s9Vl4lJ9UdRIGgrijLdU8+P0AJrL7jZuNtCaKdFB1zS74jiQ+9Nds9L1b92m4ku+wnysP0
 hTDQp7xl525up52w0krZ3TbrQ4OfzxWzbwzWdPepuYOWugWA0v7jvEnh+ZZDby6jJUg==
X-Gm-Gg: AZFdTZdL6WdE1O+AInvNorBP82tUbJTCirYtz2HJsvcwuIF0kE68KFG8e9RrftKegV9
 sr/2aygf1LXJ8scauufFVXhVlOdv6UlfcBj4/TkrMU8a94EPV/GOhrjdpkcGHxobeJenjINqyDT
 ApuDzU2uyyveLv9looOFSgxLVyG5WtWAX0+TkZIknBaHvqv1CbLlyfYybq0qzDvyLwUZEITKkqF
 vPl6VppW8EGb/CgBFXUMPk9pGamg5xo2M/G/YLwZyAz2z+lnSIt0f+DIP8Pd8Bg+2VunhRHthd+
 yvOEEKwWrjkBgFwBTzo4f9Omz30h6ziXV48d/0ytTXTXhAEpOmpdZOtEq8PIn+4s0lQtMb2VQQ1
 XVMWx7rnvEcCCPjvOxXn30wyZPe+Qs0RtdH6dV1QIsd4p/urqI5l6ThvZoxayaGl3KsPruWGgr7
 6wuz/zvN6XgGGalgQVpGiR
X-Received: by 2002:a05:701b:428a:20b0:1b5:1a0d:b544 with SMTP id
 a92af1059eb24-1b5568a145bmr35996522c88.7.1796063323409; 
 Mon, 30 Nov 2026 10:28:43 -0800 (PST)
X-Received: by 2002:a05:701b:428a:20b0:1b5:1a0d:b544 with SMTP id
 a92af1059eb24-1b5568a145bmr35996498c88.7.1796063322868; 
 Mon, 30 Nov 2026 10:28:42 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:41 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 4/7] target/hexagon: deliver floating point exceptions after
 the packet
Date: Mon, 30 Nov 2026 10:28:31 -0800
Message-Id: <20261130182834.3899244-5-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX7Wos0JY+JyrP
 oQK1sArLWRVotUhfMRL8RLDoeSS85zNk+3IaBc1VFlxFq7hRv0rCafrDr2r22ErMLVWo+gDTqM2
 fNA9qbCS/i2Im0HbTfQmMt/pnWsiNhU=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0dc05c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VhJqkpHg93cRBHTvWmEA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXxEEyWmcvdsmj
 hqWb7UGsaMyBSyD7LZKDVvtD8UEP03xLHruRMNf82NtKNrrljai1cotamgW2aoFmdI6HyZXwtzH
 XRpYqwf3qi+jfqbE/RD70HiFlCN0VeV0JmWh85uhCoN7Sxnm5zq+8+cv1Zy4b3lrbkFy4v9Yk4u
 htJ+FnZ0EGCNVoln3vp5PD6IY3A2hVVb2S5q1tGk6iGD2Qp+bT0dDURbB86utRiXWdJP7hdOwJY
 rAaIrQOmmtmHji8hipWj/mHxKNZQF0Ym973xhIIWeImRRnKxaGeSM4lvIFN2vNYWr20FIIJ0YxP
 EYd15H83RCQmuqxI7Le9QU4PFM1/wn1CNKFjEuRzti0QH9TZGNELLkiV1GS9nUNEFdVcaWDJsq4
 +wzWv7KAYjMuSUAdP045UXMM1kYjug/amwnanx5iNRR1wyX7MwRAqcQ/PbAOCoCduJznvPpF6sZ
 q9LM9onPQ6bVMVopzDw==
X-Proofpoint-GUID: W0-xx-72l-Rxz-aSS_sCZlmckZcl5xFg
X-Proofpoint-ORIG-GUID: W0-xx-72l-Rxz-aSS_sCZlmckZcl5xFg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW4gdW5tYXNrZWQgZmxvYXRpbmcgcG9pbnQgZXhjZXB0aW9uIHVzZWQgdG8gdGFrZSB0aGUgZXhj
ZXB0aW9uIGluIHRoZQptaWRkbGUgb2YgdGhlIHBhY2tldCwgd2l0aCB3aGF0ZXZlciBQQyB3YXMg
bGFzdCB3cml0dGVuLiAgVGhlCmFyY2hpdGVjdHVyZSB0YWtlcyBpdCBhZnRlciB0aGUgcGFja2V0
IGNvbW1pdHMsIGxpa2UgdHJhcDAsIHNvIHBlbmQgaXQKdGhlIHdheSB0aGUgVExCIHBlbmRzIGFu
IGltcHJlY2lzZSBleGNlcHRpb24gYW5kIHJhaXNlIGl0IGF0IHRoZSBlbmQgb2YKdGhlIHBhY2tl
dC4gIFJlcG9ydCBFTFIgYXMgdGhlIGxhc3Qgd29yZCBvZiB0aGUgcGFja2V0IHNvIHRoYXQgYSBo
YW5kbGVyCnJlc3VtZXMgYXQgdGhlIG5leHQgcGFja2V0IGJ5IGFkdmFuY2luZyBFTFIgYnkgb25l
IHdvcmQuCgpUaGlzIGVuYWJsZXMgdGhlIGZsb2F0X2V4Y3Agc3lzdGVzdC4KClJldmlld2VkLWJ5
OiBQaWVycmljayBCb3V2aWVyIDxwaWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+ClNp
Z25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0t
CiB0YXJnZXQvaGV4YWdvbi9hcmNoLmMgICAgICAgICAgICAgICAgICAgICB8ICA5ICsrKysrLS0t
LQogdGFyZ2V0L2hleGFnb24vaGV4c3dpLmMgICAgICAgICAgICAgICAgICAgfCAgMSArCiB0YXJn
ZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgICAgICAgICAgICAgICB8IDEwICsrKysrKysrLS0KIHRl
c3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X3N5c3Rlc3RzLnB5IHwgIDUgKysrKysKIDQgZmls
ZXMgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS90YXJnZXQvaGV4YWdvbi9hcmNoLmMgYi90YXJnZXQvaGV4YWdvbi9hcmNoLmMKaW5kZXggNWVl
ODdiMzIwYjYuLmRkYmNiYTljZGQwIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9hcmNoLmMK
KysrIGIvdGFyZ2V0L2hleGFnb24vYXJjaC5jCkBAIC0yMTQsMTMgKzIxNCwxNCBAQCB2b2lkIGFy
Y2hfZnBvcF9zdGFydChDUFVIZXhhZ29uU3RhdGUgKmVudikKICAqLwogI2RlZmluZSBSQUlTRV9G
UF9FWENFUFRJT04gICBkbyB7fSB3aGlsZSAoMCkKICNlbHNlCisvKgorICogRmxvYXRpbmcgcG9p
bnQgZXhjZXB0aW9ucyBhcmUgdGFrZW4gYWZ0ZXIgdGhlIHBhY2tldCB0aGF0IGNhdXNlZCB0aGVt
CisgKiBjb21taXRzLCBzbyBwZW5kIHRoaXMgb25lIGZvciBjaGVja19pbXByZWNpc2VfZXhjZXB0
aW9uKCkuCisgKi8KICNkZWZpbmUgUkFJU0VfRlBfRVhDRVBUSU9OIFwKICAgICBkbyB7IFwKLSAg
ICAgICAgQ1BVU3RhdGUgKmNzID0gZW52X2NwdShlbnYpOyBcCi0gICAgICAgIGNzLT5leGNlcHRp
b25faW5kZXggPSBIRVhfRVZFTlRfRlBUUkFQOyBcCisgICAgICAgIGVudi0+aW1wcmVjaXNlX2V4
Y2VwdGlvbiA9IEhFWF9FVkVOVF9GUFRSQVA7IFwKICAgICAgICAgZW52LT5jYXVzZV9jb2RlID0g
SEVYX0NBVVNFX0ZQVFJBUF9DQVVTRV9CQURGTE9BVDsgXAotICAgICAgICBkb19yYWlzZV9leGNl
cHRpb24oZW52LCBjcy0+ZXhjZXB0aW9uX2luZGV4LCBcCi0gICAgICAgICAgICAgICAgICAgICAg
ICAgICBlbnYtPmdwcltIRVhfUkVHX1BDXSwgMCk7IFwKICAgICB9IHdoaWxlICgwKQogI2VuZGlm
CiAKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2hleHN3aS5jIGIvdGFyZ2V0L2hleGFnb24v
aGV4c3dpLmMKaW5kZXggYWNjNjhhYTZjMjMuLjk2ZDRhNzgzZWQ0IDEwMDY0NAotLS0gYS90YXJn
ZXQvaGV4YWdvbi9oZXhzd2kuYworKysgYi90YXJnZXQvaGV4YWdvbi9oZXhzd2kuYwpAQCAtOTcy
LDYgKzk3Miw3IEBAIHZvaWQgaGV4YWdvbl9jcHVfZG9faW50ZXJydXB0KENQVVN0YXRlICpjcykK
ICAgICAgICAgYnJlYWs7CiAKICAgICBjYXNlIEhFWF9FVkVOVF9GUFRSQVA6CisgICAgICAgIGVu
di0+aW1wcmVjaXNlX2V4Y2VwdGlvbiA9IDA7CiAgICAgICAgIGlmIChldmVudF90b19ndWVzdChl
bnYsIENDUl9HRUUpKSB7CiAgICAgICAgICAgICBndWVzdF9ldmVudF9lbnRyeShlbnYsIGVudi0+
Y2F1c2VfY29kZSwgZW52LT5ncHJbSEVYX1JFR19QQ10sCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBIRVhfR0VWQl9IV19GUFRSQVAsIGZhbHNlKTsKZGlmZiAtLWdpdCBhL3RhcmdldC9o
ZXhhZ29uL3RyYW5zbGF0ZS5jIGIvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMKaW5kZXggNzk2
ZDMyYmZmOTUuLjI0NjFiMDA2NGEyIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi90cmFuc2xh
dGUuYworKysgYi90YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYwpAQCAtMTM0NSwxMSArMTM0NSwx
NyBAQCBzdGF0aWMgdm9pZCB1cGRhdGVfZXhlY19jb3VudGVycyhEaXNhc0NvbnRleHQgKmN0eCkK
ICNpZm5kZWYgQ09ORklHX1VTRVJfT05MWQogLyoKICAqIEEgdGxicCBpbnN0cnVjdGlvbiBtYXkg
ZGV0ZWN0IG11bHRpcGxlIFRMQiBtYXRjaGVzIGFuZCBzZXQgYSBwZW5kaW5nCi0gKiBpbXByZWNp
c2UgZXhjZXB0aW9uLiAgUmFpc2UgaXQgYWZ0ZXIgdGhlIHBhY2tldCB0aGF0IHJhbiB0aGUgdGxi
cC4KKyAqIGltcHJlY2lzZSBleGNlcHRpb24sIGFuZCBhIGZsb2F0aW5nIHBvaW50IGluc3RydWN0
aW9uIG1heSBzZXQgYSBwZW5kaW5nCisgKiBmbG9hdGluZyBwb2ludCBleGNlcHRpb24uICBSYWlz
ZSB0aGVtIGFmdGVyIHRoZSBwYWNrZXQgdGhhdCBjYXVzZWQgdGhlbS4KKyAqCisgKiBBIGZsb2F0
aW5nIHBvaW50IGV4Y2VwdGlvbiBlc3RhYmxpc2hlcyB0aGUgZXhjZXB0aW9uIHBvaW50IGFmdGVy
IHRoZQorICogcGFja2V0LCBsaWtlIHRyYXAwLiAgRUxSIGlzIHRoZSBsYXN0IHdvcmQgb2YgdGhl
IHBhY2tldCwgc28gYSBoYW5kbGVyCisgKiByZXN1bWVzIGF0IHRoZSBuZXh0IHBhY2tldCBieSBh
ZHZhbmNpbmcgRUxSIGJ5IG9uZSB3b3JkLgogICovCiBzdGF0aWMgdm9pZCBjaGVja19pbXByZWNp
c2VfZXhjZXB0aW9uKERpc2FzQ29udGV4dCAqY3R4KQogewotICAgIFRDR3YgUEMgPSB0Y2dfY29u
c3RhbnRfdGwoY3R4LT5wa3QucGMpOworICAgIFRDR3YgUEMgPSB0Y2dfY29uc3RhbnRfdGwoY2hl
Y2tfZm9yX2F0dHJpYigmY3R4LT5wa3QsIEFfRlBPUCkgPworICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgY3R4LT5uZXh0X1BDIC0gNCA6IGN0eC0+cGt0LnBjKTsKICAgICBUQ0dMYWJlbCAq
bGFiZWwgPSBnZW5fbmV3X2xhYmVsKCk7CiAKICAgICB0Y2dfZ2VuX2JyY29uZGlfdGwoVENHX0NP
TkRfRVEsIGhleF9pbXByZWNpc2VfZXhjZXB0aW9uLCAwLCBsYWJlbCk7CmRpZmYgLS1naXQgYS90
ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9zeXN0ZXN0cy5weSBiL3Rlc3RzL2Z1bmN0aW9u
YWwvaGV4YWdvbi90ZXN0X3N5c3Rlc3RzLnB5CmluZGV4IDc2ZTI0ODBjMWQzLi42MDY1NjcyMzBi
OSAxMDA3NTUKLS0tIGEvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3Rfc3lzdGVzdHMucHkK
KysrIGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3Rfc3lzdGVzdHMucHkKQEAgLTgyLDYg
KzgyLDExIEBAIGRlZiB0ZXN0X2Z0cnVuYyhzZWxmKToKICAgICAgICAgc2VsZi5hc3NlcnRFcXVh
bChvcy5wYXRoLmdldHNpemUoZnRydW5jX3BhdGgpLCAxLAogICAgICAgICAgICAgICAgICAgICAg
ICAgICJfdGVzdGZpbGVfZnRydW5jIHNob3VsZCBiZSAxIGJ5dGUgYWZ0ZXIgZnRydW5jIikKIAor
ICAgIGRlZiB0ZXN0X2Zsb2F0X2V4Y3Aoc2VsZik6CisgICAgICAgICIiIlVubWFza2VkIGZsb2F0
aW5nIHBvaW50IGV4Y2VwdGlvbnMgYXJlIHRha2VuIGFmdGVyIHRoZSBwYWNrZXQKKyAgICAgICAg
dGhhdCBjYXVzZWQgdGhlbSBjb21taXRzLiIiIgorICAgICAgICBzZWxmLnJ1bl9leGl0X3plcm8o
ImZsb2F0X2V4Y3AiKQorCiAgICAgZGVmIHRlc3RfYWNjZXNzKHNlbGYpOgogICAgICAgICAiIiJh
Y2Nlc3MgY2hlY2tzIFJfT0t8V19PSyBvbiBfdGVzdGZpbGVfYWNjZXNzLiIiIgogICAgICAgICB0
ZXN0ZmlsZSA9IHNlbGYuc2NyYXRjaF9maWxlKCJfdGVzdGZpbGVfYWNjZXNzIikKLS0gCjIuMzQu
MQoK

