Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE10606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FGQcq9+s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8tjIc69
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPfi-0006Lr-26; Sat, 12 Dec 2026 11:10:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPfb-0006Kq-Us
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPfZ-0008PU-T5
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:09:59 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58dPo3806729
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:09:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=ufgsYmUqlf2aLSfAnwmo3r
 Pjhuwm6i0hdGVRt21wdiI=; b=FGQcq9+sHgvswAe7PmGCmVP93iw0cvGkuYxB2V
 Q/y0fmYcvKtirXRordp3yJF25kA1TMX38SxlW8iPhuRI5RQJO6SmnM1uZxf/4DAG
 ojuIeYBEHrKnf3PL7EkDxB6NS3uBb41nYngI5t2NbFSchBXt2cw85CIh2CtEMyOv
 LxhVjNraStZaolZmIkq+OPDg1JK5tV4x7r9Pniv9BgJl0At0QDcaTpH+z+CbE3Yt
 4KDjB9yxvuzzZ8p55p4UrhneBJ4eesAraF8IejNwP/b2xvnbciYWz0joi4QZWEuK
 covcjMIQdISERXgOgB06/PKv6j668la/dxbeqfUPSgmQ7BkQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk610pb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:09:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a65fca25so2454709eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 08:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797091795; x=1797696595; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ufgsYmUqlf2aLSfAnwmo3rPjhuwm6i0hdGVRt21wdiI=;
 b=B8tjIc690Ep24R+Tujoh4cVNPaoUd1MgOPfengnCZKN4xLtWpOWrMM79P9Vys1RhN+
 B5OgXs9bHcvIu4MWjLC5ZohQmmlxtxHLznVivDHNhyO8Pj9Nos+gdpcRxUYxsszUxB9G
 G1ZKDTcw9uwkllIjjEj2GSDWkZvpjyd0y69fJKdqWlAlB0UzEcVOTJ6fiKbgWhZuoQWM
 wjvZqEC3CD3luyyLnu+f2BdHg9ijXLxXNi6dPP2op7rmhwfh4gUO/XmY8kqhPapZj5Dt
 LU/nBIw957nrPajE3/ht1hPmwZ6VvtJDe8VZqdDzQV03EAHqpiIAPAvYuB6rQxvdw4Ch
 kY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797091795; x=1797696595;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ufgsYmUqlf2aLSfAnwmo3rPjhuwm6i0hdGVRt21wdiI=;
 b=U08vXAT9inKZ4nhnRAtL0m8Smr4gGcK7+UgLMBp7uufGoR6Phj56mPMbSO/NEy2B3T
 xI8NGWb30MV8dF5hWf/Uq/CtqvHcgp649132wEczhUlRo3mJtRHsEyJJ7BYnKuB4TKSQ
 o4JEdmiST9ZYLNt/YxpgPyQWz6FJqPQFUJEZGA83dqQWEq091pHxXJFkkUNhAPHXsggf
 HFMzwSAU8/bBe4D+KJSFg+31k0hukvDjQ3wHw+5nDChlCTieP+VhT7IEO3JQNDDHqBNp
 j5Zh/p4iTTKet1bZ623a6DaHj1hvWnEMCNUHq0cHupGazksvNhxdew8Rdixnf4j7GOGG
 7hFg==
X-Gm-Message-State: AB4q+uH47GgxGWzX00K6s+fbpyMp8h80kkIRdC6LmyKXcLUVjYs1YpHq
 +Rbmy6DZZ6unQMi7CQ1Wd35+lTsCQEG7yV867F86xTOEZ56iKK9GwXnWEWgUXmvtPAdHS+FiSrL
 kihEBpxpsmzLVVR7h9ufXPSwmYUlfndy53detIhqalBJpPztNhjaI7jECiKrxEYvqIw==
X-Gm-Gg: AZFdTZfXlww98FQkuA8jB5LmyhZtNyJJYv37TnYlKDOiTLo2n0BX9Jv48g1fntoGi9r
 vPpkHKJ4u+ZaTCvfTaF0qLU6dcwsdtAOcGTzEBL3LXf+Bli9HgK/hRivz8cSnWElNok2rNTy4Z9
 b3zdMdpC7yUaDKKP11kd0wt4iI6YYFlHmNxcNZJ3x9XkuPtYmY9YIVCiic3tdZsMBk/KEa2owoH
 uO4nAwDV1+S6q+efeB12LNOBAakvcFsLCirBlDVWaQkpOY8x4+SHNVi6t/x2aT1TY3Yq/sScSYQ
 7z9Sp2h1VOyBn1u80DRdcMEZ+vK6h74FgNJCSlWmyjkGpE0eyUXvf5GyBjqHoQqWs5CyRxDGv+K
 2LYnz75h8WU3UB7fDb0+qDlibvyRJOehZaIAOBpcrUe/oKQ83tJoZFCBXQmczjwEZD305xS/iLt
 0PtCVBEZHo8ZHcJ5XMrNml
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id
 5a478bee46e88-389fc93a7d3mr1459606eec.15.1797091794495; 
 Sat, 12 Dec 2026 08:09:54 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id
 5a478bee46e88-389fc93a7d3mr1459581eec.15.1797091793864; 
 Sat, 12 Dec 2026 08:09:53 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770bd70sm8210730eec.24.2026.12.12.08.09.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:09:53 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 00/10] Hexagon: add PMU support
Date: Sat, 12 Dec 2026 08:09:42 -0800
Message-Id: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfXzLv0ctGTOFGA
 wpYj/fYFRpJB6q5aHmroXCO6GIwZnU/u9O+W3BEWYfo6JO0ueSxGtpO9TUcnTZ9m/pYk6/4Ocke
 cwT2YmUO3V7qiluzUijwKcTzUD1U5p4O+N4yf+R/rLkbYilFwoLRsR69kDRgqtet34YvFDtVsIp
 0xF2EPLJGhj+ty4Erjk+f3z+ZgM6fRElwZjoXjaOugtRvrccHuqqwdczRMbHP7y7fCUkNkyH1c+
 mQKFIpu+L4xG5//sGUchP+IJirZcmqenj7FJrhySmDjeaF7e6EB9n5dmwHJxZYgJ8PNulUpm113
 P2Z4VopD5c2XAWCFhkmyFJShKQxWDxiA68PkzCUxIYXO+3bJmd8dIuSwI1ZqSbT3UrvKzSxd3cj
 5Horm2UAw7P7+SkwqUWPJj1dYKWfSyq+EstQ3gCr1vhBcJSR2xg8Cc2ih67ZzmOTtnKTfGEB2bJ
 JzvqzP1U1Xne/EPMJRA==
X-Proofpoint-GUID: k_c8oCZgU132L6E3TQk0VmXeKBvV5MFV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX2IlXZI8zOWZp
 yszu/f9TQ1GlGnl0iv+8iTGDouphwkGmt2Z/aXFXO8y0lng8KVRL0QMq2guWCuuODhk/o0fizJn
 3ckQe8zMUhdyuHkpEsZWKog12Hjkn6Y=
X-Proofpoint-ORIG-GUID: k_c8oCZgU132L6E3TQk0VmXeKBvV5MFV
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d71d3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=svEH_JMeJcjU7oucmP8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120064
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW1wbGVtZW50IHRoZSBIZXhhZ29uIFBNVS4gIEZvciBub3csIHdlJ2xsIGNvdW50IHNpbXBsZSBl
dmVudHMgZm9yIHNjYWxhciwKSFZYLCBITFggYnV0IG5vdCBib3RoZXIgd2l0aCB0aGUgZXZlbnRz
IHRoYXQgd291bGQgcmVxdWlyZSBzbG93LCBzb3BoaXN0aWNhdGVkCmxvZ2ljIHNwYW5uaW5nIG11
bHRpcGxlIENQVXMuCgpJbiB2MjoKLSBmbHVzaCB0aGUgcG11IGNvdW50cyBvbiBhIG1pZC1UQiBy
ZWFkLgotIGRlY29tcG9zZWQgdGhlICJpbXBsZW1lbnQgUE1VIiBwYXRjaC4KLSBjaGFuZ2VkIFBN
VUNvdW50ZXJzIHRvIFBNVVRhbGxpZXMgd2hpbGUgdXNpbmcgbWFjcm9zIHRvIHJlZHVjZQpyZXBl
dGl0aW9uIG9mIHRoZSBmaWVsZCBuYW1lcy4KCnYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9x
ZW11LWRldmVsLzIwMjYxMTI2MTgzODEyLjEzNjY4ODMtMS1icmlhbi5jYWluQG9zcy5xdWFsY29t
bS5jb20vCgpCcmlhbiBDYWluICgxMCk6CiAgdGFyZ2V0L2hleGFnb246IHJlbW92ZSBRRU1VLXBy
aXZhdGUgZXhlY3V0aW9uIGNvdW50ZXJzCiAgdGFyZ2V0L2hleGFnb246IGFkZCBQTVUgc3lzdGVt
IGFuZCBndWVzdCByZWdpc3RlcnMKICBody9oZXhhZ29uOiBhZGQgUE1VIGRldmljZQogIHRhcmdl
dC9oZXhhZ29uOiBpbXBsZW1lbnQgUE1VIHJlZ2lzdGVyIGFjY2VzcwogIHRhcmdldC9oZXhhZ29u
OiBjb3VudCBzY2FsYXIgUE1VIGV2ZW50cwogIHRhcmdldC9oZXhhZ29uOiBhZGQgVVBNVUNOVCB1
c2VyLW1vZGUgY291bnRlciByZWFkcwogIHRhcmdldC9oZXhhZ29uOiBjb3VudCBIVlggUE1VIGV2
ZW50cwogIHRhcmdldC9oZXhhZ29uOiBjb3VudCBITFggUE1VIGV2ZW50cwogIGRvY3Mvc3lzdGVt
L2hleGFnb246IGRvY3VtZW50IFBNVSBhbmQgbGltaXRhdGlvbnMKICB0ZXN0cy9mdW5jdGlvbmFs
L2hleGFnb246IHVwZGF0ZSBhcmNoIHRlc3RzIHRvIHYwLjMuNwoKIGRvY3Mvc3lzdGVtL2hleGFn
b24vZW11bGF0aW9uLnJzdCAgICAgICAgICAgfCAgMzQgKysrCiBpbmNsdWRlL2h3L2hleGFnb24v
aGV4YWdvbi5oICAgICAgICAgICAgICAgIHwgICAxICsKIGluY2x1ZGUvaHcvaGV4YWdvbi9oZXhh
Z29uX3BtdS5oICAgICAgICAgICAgfCAgNTEgKysrKwogdGFyZ2V0L2hleGFnb24vY3B1LmggICAg
ICAgICAgICAgICAgICAgICAgICB8ICA1MiArKystCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVy
LmggICAgICAgICAgICAgICAgIHwgICAzICsKIHRhcmdldC9oZXhhZ29uL2hlbHBlci5oICAgICAg
ICAgICAgICAgICAgICAgfCAgIDEgKwogdGFyZ2V0L2hleGFnb24vaGV4X3JlZ3MuaCAgICAgICAg
ICAgICAgICAgICB8ICAyNCArLQogdGFyZ2V0L2hleGFnb24vcG11LmggICAgICAgICAgICAgICAg
ICAgICAgICB8IDE5OSArKysrKysrKysrKysrKwogdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmgg
ICAgICAgICAgICAgICAgICB8ICAxNCArLQogaHcvaGV4YWdvbi9oZXgtc3Vic3lzLmMgICAgICAg
ICAgICAgICAgICAgICB8ICAxNCArCiBody9oZXhhZ29uL2hleGFnb25fZ2xvYmFscmVnLmMgICAg
ICAgICAgICAgIHwgIDE3ICstCiBody9oZXhhZ29uL2hleGFnb25fcG11LmMgICAgICAgICAgICAg
ICAgICAgIHwgMTEzICsrKysrKysrCiB0YXJnZXQvaGV4YWdvbi9jcHUuYyAgICAgICAgICAgICAg
ICAgICAgICAgIHwgIDI3ICstCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMgICAgICAgICAg
ICAgICAgIHwgMjc0ICsrKysrKysrKysrKysrKysrKystCiB0YXJnZXQvaGV4YWdvbi9nZGJzdHVi
LmMgICAgICAgICAgICAgICAgICAgIHwgICA2ICstCiB0YXJnZXQvaGV4YWdvbi9nZW5wdHIuYyAg
ICAgICAgICAgICAgICAgICAgIHwgIDU3ICsrLS0KIHRhcmdldC9oZXhhZ29uL21hY2hpbmUuYyAg
ICAgICAgICAgICAgICAgICAgfCAgMjUgKy0KIHRhcmdldC9oZXhhZ29uL29wX2hlbHBlci5jICAg
ICAgICAgICAgICAgICAgfCAgMjIgKysKIHRhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jICAgICAg
ICAgICAgICAgICAgfCAyMTEgKysrKysrKysrKysrLS0tCiBnZGJzdHViL2dkYi14bWwvaGV4YWdv
bi1zeXMueG1sICAgICAgICAgICAgIHwgIDc5ICsrKy0tLQogaHcvaGV4YWdvbi9tZXNvbi5idWls
ZCAgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24v
dGVzdF9hcmNoX3Rlc3RzLnB5IHwgIDQ0ICsrKy0KIDIyIGZpbGVzIGNoYW5nZWQsIDExMzUgaW5z
ZXJ0aW9ucygrKSwgMTM0IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUv
aHcvaGV4YWdvbi9oZXhhZ29uX3BtdS5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGFyZ2V0L2hleGFn
b24vcG11LmgKIGNyZWF0ZSBtb2RlIDEwMDY0NCBody9oZXhhZ29uL2hleGFnb25fcG11LmMKCi0t
IAoyLjM0LjEKCg==

