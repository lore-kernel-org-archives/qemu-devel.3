Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC8D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XKl9vMb4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ayn3uh82
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhD-0005mi-Kk; Tue, 01 Dec 2026 16:47:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh5-0005js-DC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh3-0005m6-9B
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:23 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JfPJ8079541
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TCwpRvsHzZS5X05W5xXrvqs6CfCp4kY+WC7y5Jud9CI=; b=XKl9vMb4q+viKng3
 lrtEgZwLIVsLoksIIi0TdujEwIjnT0/gBN3CCESqB7lYFrW/wRJ5qOfCltXKjUC+
 8rn/S2OyQPkH/x17bvZLqabklSHe1XBWIRCcdxk2u5dwZTnh1Ik+/lgMD8PBkZIG
 lN4u1Rf+QrPxt+hwLgL9CQUb+Bw53g8b/vihLwM//QI0NAbQeQWt3vrNNa6LVPdg
 A1kqz2FldWGhijO2EMXmfrwQpZfhMmPgkh8ycbLIlllh++v23KWXFfeDh4FlZdQv
 1j0CBk86aMR+BbhyO8hkbVFB4OFd96OIiFEUj8Ze/DnmBorxcZlHxWG+oQ6FgoGd
 FyBw5g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m88cjc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:20 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-14373747468so11749313c88.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161639; x=1796766439; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TCwpRvsHzZS5X05W5xXrvqs6CfCp4kY+WC7y5Jud9CI=;
 b=Ayn3uh829iLWQjxYS43vRWKnsibUpt/WYB8deAg5RQ9aVpFMF6SXav8fMDoAZhDcO9
 W1bxHhzuTcM0zb2CbRsu8/lJoOs8vNq5m33Cctfy/dS63ZyqhVZByF9IrTQ6p5/auQcz
 /qId5/S7/fpC2PU0orFKKZe8PYBHcHNaPf27s0ubQc3vjQXyJEcSGQKhQJ1G5e5N37ZF
 w/c058iXHbcku+r9uYLqtsYrqR5VMssINeHW2PVnJzDsXNbo6aIFTp9Bo1vmWKWKJrVf
 y85cAn79bhKZYBQgXabCxnYwJg+YDzAOZ/OddDFtFejCv/kn8VEwe5vQrIyRdyGCegDh
 B2qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161639; x=1796766439;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TCwpRvsHzZS5X05W5xXrvqs6CfCp4kY+WC7y5Jud9CI=;
 b=s1Z4qZ1PpAa0KlDi/VFVFyTPsgFF4aoleDrmRleFY6m7IxirA5d625Y1zsNuMJiu7V
 poAxT2VahNfqogKmxxFRZTSDhER+vCSHY4wwt4BirsxEMv5Cqs4Omp6BdG7y1nxL6vB9
 GhTV7eVze7k6BCG6Ow9sB9tSb1PVm3DnyhqelADm9Ye6Eb9QtJmEgsPkZqTNLPZyhYlP
 5VtZarHcHCiITwaT0H3L0bU6HUhf1MUU3eldAge/mHMcNkI8mOkVqW4O83QLeLR4UYV5
 EAN4Z0MIYOE229qWaZUYo32Fe6hTKj99bq6SKtQk8xCCV2cSWfb4Kpx50DZJXK+SSqyw
 MGFw==
X-Gm-Message-State: APuU4Z9Lib9WVkHIIWu8g4yihQ67HF5ohQ/nQcEePB2kYmcMLU2An7TJ
 ZGOfVWZ6FN8t8vZiwKV/eJilneqv1goxYpSx+bQTXcRDZ1TXvrQUE9yTgxCrhaHG4DVlXqf7fS4
 kNdYqTDUCQhXfkcqd3IvyWD9i8UnvYmvxFjkokYAv3w27rMtLGFUxQ5ocyZiSac9dHQ==
X-Gm-Gg: AZFdTZd59ytDK9S036UePG5LJLA09w3RudA7jfTUFYE916SGTgR3EQvIte8/nzi4q6j
 fsf+4qffr7amtm2ZqziEbrj1MHv8Vtt1qCCPB6mUQBox2CF3oS+iMU5VNhz1/UZvD43fRs8EmyY
 Bmik3ZBHf2b0/tgzo+JCYdYtLdWKsq7Dthi82EZJXXhMEt6wTcn6JkrmcZSrY2ZcuWKmMzQ5WFZ
 VbbrARR4qpL/Hz2Hjig5wNdUyzGaJ/JhWiMPgXTopA8WIir6CPDQ3pwjk5fBmWJlp747LYz1/V6
 GLD/nkr5bUVplGT145jjmszNhLlgR4lkErlWigmmomJhPcWaSYYoQDoKkX679nmrTAXC134sD+i
 DfCqc744q1LKEY9waWWJOW6fBlKJ6rhURjCS6EEChnzbxIjW23GMtcx/MaUHZ7vvU9joXzdLwMx
 shEb2TtmsNe9JkuDg/2N6Z
X-Received: by 2002:a05:7022:282:10b0:1b5:bdef:b11b with SMTP id
 a92af1059eb24-1b5bdefb46fmr2784650c88.35.1796161638962; 
 Tue, 01 Dec 2026 13:47:18 -0800 (PST)
X-Received: by 2002:a05:7022:282:10b0:1b5:bdef:b11b with SMTP id
 a92af1059eb24-1b5bdefb46fmr2784633c88.35.1796161638408; 
 Tue, 01 Dec 2026 13:47:18 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:17 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 1/6] roms: add hexagonMVM submodule and minivm build
Date: Tue,  1 Dec 2026 13:47:10 -0800
Message-Id: <20261201214715.3042464-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX/qAmF8mfctQR
 0swCm8RWpqcsI2V0wofo+hA0PKTlTwod2AMO91qZSEZrzzyFTeLPDsNnWEzpo5eZeY+Qc2SbkgV
 WMgLiMrGz54pYadHuv7Lr4WspK1rkX8=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f4068 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Ob4EKmmQrAjYPEsNCAQA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: WeWz1f6OtZkb_hSY2OPHnFcJ3VJAf7mF
X-Proofpoint-GUID: WeWz1f6OtZkb_hSY2OPHnFcJ3VJAf7mF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX78b0klooJ/aM
 /SayOlMcVisCv8ckmUW+IQY8FPzJy7t/0rzKSF3KHj5ayv5QTS7opDuhrFTOpDkW0HkIZN/AUjO
 mtg5OIaQ7Kub7UUwaTW2+MnQikjaX/k+IIpGjkYhHi7+ZGUOoVugBJ0+8QxkyzpHfNhLXd6krGP
 tr7lungFIpd0d+5EkguGu0fBcg9T+VYE6VN5W0zWROWeILxjU+E4RcQmasgCnwQT/U5KPMJ9l6x
 3yF1dZi/tfG/mK9yutSRTFrA+B6NsVab9zNwQXUuFEbWbKbzr9bzZ/9j5gr9cHXbgHrcS597sCh
 I4Gy1k/I45JIG5m8lfWdESUU9qSUzOrlmKUATD0kyYdliFxpSDmJK81rRm3S5pY8sVvMxYm6w+n
 o8N9Sumbc7QPv1bpSiNJySKMPio9tsKeN1BcAfSclgU6m+1bBnqDiQzzarPWIlUAwxHE8uSlZUB
 17Zf5/g5tl7H+Mb4+iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010086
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

bWluaXZtIGlzIGEgSGV4YWdvbiBWaXJ0dWFsIE1hY2hpbmUgbW9uaXRvci4KCkJ1aWxkIGl0IHdp
dGg6CgogIG1ha2UgLUMgcm9tcyBoZXhhZ29uLW1pbml2bS08bWFjaGluZT4KClRoaXMgbmVlZHMg
dGhlIFJ1c3QgbmlnaHRseSB0aGF0IGhleGFnb25NVk0gcGlucyBhbmQgbGxkIGNhbGxlZApoZXhh
Z29uLXVua25vd24tbm9uZS1lbGYtbGQubGxkIGluIFBBVEguCgpTaWduZWQtb2ZmLWJ5OiBCcmlh
biBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogTUFJTlRBSU5FUlMgICAg
IHwgIDEgKwogLmdpdG1vZHVsZXMgICAgIHwgIDMgKysrCiByb21zL01ha2VmaWxlICAgfCAyNCAr
KysrKysrKysrKysrKysrKysrKysrKysKIHJvbXMvaGV4YWdvbk1WTSB8ICAxICsKIDQgZmlsZXMg
Y2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTYwMDAwIHJvbXMvaGV4YWdv
bk1WTQoKZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMKaW5kZXggYWQ5ZGZj
NDM4OTguLmUzNWM4ZDg2NWEwIDEwMDY0NAotLS0gYS9NQUlOVEFJTkVSUworKysgYi9NQUlOVEFJ
TkVSUwpAQCAtMTM5OSw2ICsxMzk5LDcgQEAgRjogZG9jcy9kZXZlbC9oZXhhZ29uLXN5cy5yc3QK
IEY6IHBjLWJpb3MvaGV4YWdvbioKIEY6IHJvbXMvaGV4YWdvbi1oeXBlcnZpc29yCiBGOiByb21z
L2hleGFnb24taHlwZXJ2aXNvci12ZXJzaW9uCitGOiByb21zL2hleGFnb25NVk0KIAogTG9vbmdB
cmNoIE1hY2hpbmVzCiAtLS0tLS0tLS0tLS0tLS0tLS0KZGlmZiAtLWdpdCBhLy5naXRtb2R1bGVz
IGIvLmdpdG1vZHVsZXMKaW5kZXggNzA0MmI1OTlmNjUuLjFhOTliMjY5OTRlIDEwMDY0NAotLS0g
YS8uZ2l0bW9kdWxlcworKysgYi8uZ2l0bW9kdWxlcwpAQCAtNDgsMyArNDgsNiBAQAogW3N1Ym1v
ZHVsZSAicm9tcy9oZXhhZ29uLWh5cGVydmlzb3IiXQogCXBhdGggPSByb21zL2hleGFnb24taHlw
ZXJ2aXNvcgogCXVybCA9IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvaGV4YWdvbi1o
eXBlcnZpc29yLmdpdAorW3N1Ym1vZHVsZSAicm9tcy9oZXhhZ29uTVZNIl0KKwlwYXRoID0gcm9t
cy9oZXhhZ29uTVZNCisJdXJsID0gaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9oZXhh
Z29uTVZNLmdpdApkaWZmIC0tZ2l0IGEvcm9tcy9NYWtlZmlsZSBiL3JvbXMvTWFrZWZpbGUKaW5k
ZXggYmNkZTY4MzU4NTEuLjcyM2E3MzY2NDBlIDEwMDY0NAotLS0gYS9yb21zL01ha2VmaWxlCisr
KyBiL3JvbXMvTWFrZWZpbGUKQEAgLTc1LDYgKzc1LDEyIEBAIGRlZmF1bHQgaGVscDoKIAlAZWNo
byAiICBxYm9vdCAgICAgICAgICAgICAgLS0gdXBkYXRlIHFib290IgogCUBlY2hvICIgIGhwcGEt
ZmlybXdhcmUgICAgICAtLSB1cGRhdGUgMzItIGFuZCA2NC1iaXQgaHBwYSBmaXJtd2FyZSIKIAlA
ZWNobyAiICBoZXhhZ29uLXFjczY0OTAtY2RzcCAtLSB1cGRhdGUgSDIgZmlybXdhcmUgZm9yIHFj
czY0OTAtY2RzcCIKKwlAZWNobyAiICBoZXhhZ29uLW1pbml2bS1xY3M2NDkwLWNkc3AgLS0gdXBk
YXRlIG1pbml2bSBmaXJtd2FyZSBmb3IgcWNzNjQ5MC1jZHNwIgorCUBlY2hvICIgIGhleGFnb24t
bWluaXZtLXNtODk3NS1uc3AgLS0gdXBkYXRlIG1pbml2bSBmaXJtd2FyZSBmb3Igc204OTc1LW5z
cCIKKwlAZWNobyAiICBoZXhhZ29uLW1pbml2bS1zYTg3NzVwLWNkc3AgLS0gdXBkYXRlIG1pbml2
bSBmaXJtd2FyZSBmb3Igc2E4Nzc1cC1jZHNwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNj
ODQ4MHhwLW5zcDAgLS0gdXBkYXRlIG1pbml2bSBmaXJtd2FyZSBmb3Igc2M4NDgweHAtbnNwMCIK
KwlAZWNobyAiICBoZXhhZ29uLW1pbml2bS1zYTg3OTdwLW5zcDAgLS0gdXBkYXRlIG1pbml2bSBm
aXJtd2FyZSBmb3Igc2E4Nzk3cC1uc3AwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNpbSAt
LSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciB0aGUgc2ltIG1hY2hpbmUiCiAJQGVjaG8gIiAg
aGV4YWdvbi1zbTg5NzUtbnNwIC0tIHVwZGF0ZSBIMiBmaXJtd2FyZSBmb3Igc204OTc1LW5zcCIK
IAlAZWNobyAiICBoZXhhZ29uLXNhODc3NXAtY2RzcCAtLSB1cGRhdGUgSDIgZmlybXdhcmUgZm9y
IHNhODc3NXAtY2RzcCIKIAlAZWNobyAiICBoZXhhZ29uLXNjODQ4MHhwLW5zcDAgLS0gdXBkYXRl
IEgyIGZpcm13YXJlIGZvciBzYzg0ODB4cC1uc3AwIgpAQCAtMjQ3LDYgKzI1MywyNCBAQCBoZXhh
Z29uX2gyX2NvbW1vbl9mbGFncyA9IFVTRV9QS1c9MCBUQVJHRVQ9b3B0IE5VTExfQU5HRUxfVFJB
UD0xIFwKIAlIMktfR0lUX0NPTU1JVF9MT05HPTB4JChIMktfQ09NTUlUKSBcCiAJSkZMQUc9LWok
KHNoZWxsIG5wcm9jKQogCisjIE5lZWRzIHRoZSBSdXN0IHRvb2xjaGFpbiBwaW5uZWQgYnkgbWlu
aXZtIGFuZCBhIEhleGFnb24gTExWTSBsaW5rZXIgb24gUEFUSC4KK2hleGFnb25fbWluaXZtIDo9
IGhleGFnb24tbWluaXZtLXFjczY0OTAtY2RzcCBoZXhhZ29uLW1pbml2bS1zbTg5NzUtbnNwIFwK
KwloZXhhZ29uLW1pbml2bS1zYTg3NzVwLWNkc3AgaGV4YWdvbi1taW5pdm0tc2M4NDgweHAtbnNw
MCBcCisJaGV4YWdvbi1taW5pdm0tc2E4Nzk3cC1uc3AwIGhleGFnb24tbWluaXZtLXNpbQorCisu
UEhPTlk6ICQoaGV4YWdvbl9taW5pdm0pCitoZXhhZ29uLW1pbml2bS1xY3M2NDkwLWNkc3A6IG1p
bml2bV9sb2FkX2FkZHIgPSAweDg4ZjAwMDAwCitoZXhhZ29uLW1pbml2bS1zYTg3NzVwLWNkc3A6
IG1pbml2bV9sb2FkX2FkZHIgPSAweDliODAwMDAwCitoZXhhZ29uLW1pbml2bS1zYzg0ODB4cC1u
c3AwOiBtaW5pdm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc2E4Nzk3
cC1uc3AwOiBtaW5pdm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc204
OTc1LW5zcDogbWluaXZtX2xvYWRfYWRkciA9IDB4OWI5MDAwMDAKKyQoaGV4YWdvbl9taW5pdm0p
OiBoZXhhZ29uLW1pbml2bS0lOgorCSQoTUFLRSkgLUMgaGV4YWdvbk1WTSBtaW5pdm0gXAorCQkk
KGlmICQobWluaXZtX2xvYWRfYWRkciksTUlOSVZNX0xPQURfQUREUj0kKG1pbml2bV9sb2FkX2Fk
ZHIpKQorCWNwIGhleGFnb25NVk0vdGFyZ2V0L2hleGFnb24tdW5rbm93bi1ub25lLWVsZi9yZWxl
YXNlL21pbml2bSBcCisJCS4uL3BjLWJpb3MvaGV4YWdvbl9taW5pdm1fJChzdWJzdCAtLF8sJCop
CisJY2htb2QgLXggLi4vcGMtYmlvcy9oZXhhZ29uX21pbml2bV8kKHN1YnN0IC0sXywkKikKKwog
LlBIT05ZOiBoZXhhZ29uLXFjczY0OTAtY2RzcCBoZXhhZ29uLXNtODk3NS1uc3AgXAogCWhleGFn
b24tc2E4Nzc1cC1jZHNwIGhleGFnb24tc2M4NDgweHAtbnNwMCBoZXhhZ29uLXNhODc5N3AtbnNw
MCBcCiAJJChoZXhhZ29uX2gyX2Jvb3RlcnMpICQoaGV4YWdvbl9oMl9sb2FkbGludXgpCmRpZmYg
LS1naXQgYS9yb21zL2hleGFnb25NVk0gYi9yb21zL2hleGFnb25NVk0KbmV3IGZpbGUgbW9kZSAx
NjAwMDAKaW5kZXggMDAwMDAwMDAwMDAuLmU3MWMxNDk3M2U5Ci0tLSAvZGV2L251bGwKKysrIGIv
cm9tcy9oZXhhZ29uTVZNCkBAIC0wLDAgKzEgQEAKK1N1YnByb2plY3QgY29tbWl0IGU3MWMxNDk3
M2U5ZmU5ZTM2MjM4YjI3YTY3OTRkZjRlMDcwMTc1MWEKLS0gCjIuMzQuMQoK

