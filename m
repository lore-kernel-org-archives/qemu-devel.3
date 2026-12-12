Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FF3606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gCl2ODzq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krV1algV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPga-0006cF-Oi; Sat, 12 Dec 2026 11:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPg2-0006Nu-VY
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPg1-0002d1-3Q
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 11:10:26 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Vv72983195
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1xY4qbyKZjKqzAV9B2ae1D0/Wq7HHA77t6huXDwhDhw=; b=gCl2ODzqWxC1olOM
 2FNYqDgXVWSIs+NDLE27POKHAGsLHWEBfDOetUA4hh9Xjzfp0Ae7/7JSK6idGH3G
 MrgXYQi4l3DujP1+5rVH2JioJQphLU9PB8CJkDzquC4FKkEWZARn/Di51f0dCcUY
 ozw10qFTz5ohBX4EB9H4b84XktjOPveXSb9iZxMSObp9HmDDVk5AfNyxhlqfLP6d
 UMZz8TU8AgSWnw1ji62eLNONaTnCyAzmgdJZGDpCUh12UK/BnuduPY6exW8tysDp
 MenzAFHbDMBKHfySgjud8vF6Zifx43gQb/KIb3W8R3144dj4eBCx/BIclwpF+tWu
 jcLTKQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh91u0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 16:10:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso879811eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 08:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797091823; x=1797696623; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1xY4qbyKZjKqzAV9B2ae1D0/Wq7HHA77t6huXDwhDhw=;
 b=krV1algVD/5fA/Q4Y5vC2pbITqBlnfeWoUd7BNqovt2jSSkeEzH3qK9rfF82WUIHOT
 qIdvuWnBYd5yEa7kxRZXQ8oJISdT4ZtsK48Wc6wrGPIfEJXTy/SD03EXBph0EDXijy1t
 8w5W8jqtfsLxwNcYYE7dJcuMqfB4vgW2K3WKMQfF1dUVDYFN9OHClRo/ziNl6lv3KR3c
 OelyFE4J6wUNINWdtEbIzwzPFbHshrbc2Nf6uHkAZG4swUTwua9LjO+dVlFdQC7iQUrv
 637+F1gsqRISqoUjA+HkljHpsHv2pVYyWhv4JB6iGl9A1sMZbBHR73ZZ4qqrrfe8714v
 E9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797091823; x=1797696623;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1xY4qbyKZjKqzAV9B2ae1D0/Wq7HHA77t6huXDwhDhw=;
 b=K+l5o4IbdjC1cX2SBqijbeknKC5Yv2Rchev8+bSu3ES7m+KPzFAgYZ031mJMNtNHUx
 KAqax3SVze2ZManS1KJ+7MsRW9YYATpWYF0/HkGAg4RLTwZkZdtgecHJCZDtihZtB/lh
 /rz/x5Ca/++Jlxf8zZDFt8/LYUqpPW4mOsbjonS6WR/ZRN6zhSC5PYDjvVlR7TFAPnPw
 /UZbVe8qCuHztH+IpqKZcIpPNfzPf9oUVXcM9MXMAk9rlLMzb8XG2oxj3bye6rUVG1MM
 QXgWxM+AdhrHR1yeU2l5R9r7OGKf1LMBmKQPq+X3mgrxcqsEJybC6FzDH5ZgtYloDbto
 UvUg==
X-Gm-Message-State: AB4q+uFhN1OaEUfU3dLjj3D+xf+lt4/ycKXxEhLBWBjk7WK9mLiOU199
 WcmH2CQoxtlgqYIMX3WLWiT2KVRTIr/lKwzmUIG017/dLglnyze/lJhm6KxJC89pzaUq2mnsJcb
 pxr+yVumnl8uL3BQjOneQC58I9UZFZ7D4xRJAoewlf7nRmODaaKpdI2oiqcKSXx2+zQ==
X-Gm-Gg: AZFdTZeFy2f/YgsppZHJB7D4EcHmK2MgUP0zqXqWM+x5B7bfTajoi2BvYorgQcW3d7o
 HoJVQgMDQgik32zBE7EQQ5Yh6I8MTty2cBQnEyioh4fOOdJnOY3hJiC/pWRDADPipgIPZ2WyU7w
 MhzJOnjx3VdY6V41MIEYTq9ZzdQGWoLq6Ex1REAJMt8Ziq5Zk/NfWoxYGhewb7GfO+NzhkUfJt5
 K8kOwaw+5yj4wGzMbtxx0jXXsM+TZaBmIBbkoBaTWo/SPRK4WUbKKHKk6bezTJW8P8hKEr5hoOV
 Z/HboPt1odgV8dBHe2a2j44XE/MDw6oKaS2mInDGksh14KmGGS0IE0pTtE3dxcOtGr3tAG1zMmi
 QkV3RQelXK8MNUU+tnXq63XSHPVr0VgGrOHmckkeLv3LTmg/wZYdEAboyN3EOT2CRyy/ZA8R2u/
 trIuT2GKFNEq5BX5LCx2Zl
X-Received: by 2002:a05:7301:5f04:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-389fc959539mr1406875eec.24.1797091823170; 
 Sat, 12 Dec 2026 08:10:23 -0800 (PST)
X-Received: by 2002:a05:7301:5f04:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-389fc959539mr1406862eec.24.1797091822768; 
 Sat, 12 Dec 2026 08:10:22 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770bd70sm8210730eec.24.2026.12.12.08.10.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:10:21 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 10/10] tests/functional/hexagon: update arch tests
 to v0.3.7
Date: Sat, 12 Dec 2026 08:09:52 -0800
Message-Id: <20261212160952.1363423-11-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX9GLixEUOpR7i
 Zu1UkMcyyxcSs6nZKHp92DaqZtHt88NvLUozyCzBE2KsjqysMt5tvkJTePLGjAL+FgG63zFgwxV
 yT2cLCKbPeuj5B0l90UKbGDnqf7F+8K+OnZLHm4bj7FWN1NqlOkRGhhChJdFO5aLr5ImsAPbeKc
 a/AmTwUQJ0U0Bbb+/vfpvKAvfHgN4FcifRvbYlD/cqiQ6HR2DuVh+WxVRWQXJWeRdtERpT6WiQI
 HC25WQlCzK+4ljqA5c5acCvVRqsukBBVTPWV/La623eezJCvQAQeOrKMcPu3LrOxgFyig1VvtA+
 bAHVsElFD0SnA1rnE0odRo9WwpkiDBXwiu4jaCkB7sd5+gRMfl0Gsof1cXcEnjMPh8aJzd0mS54
 jQMrnTwLPWXXsjnWJLa3IWbaNEhR9XwXqywz0Cjksf1fky+qfiN+PQkjdPQ8GquFVQXpUuzlmfb
 nZOrUjw7p1vZ9pjvfvQ==
X-Proofpoint-GUID: CFR1-CnrzlDMBg1xuYUqEhT4N75TUXjZ
X-Proofpoint-ORIG-GUID: CFR1-CnrzlDMBg1xuYUqEhT4N75TUXjZ
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d71f0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=5vFef2XoAAAA:20 a=EUspDBNiAAAA:8 a=uwANM8pl1I5116AnhqAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NCBTYWx0ZWRfX+M9PS3jvqiGf
 2fhfW4aqLLiR6jLrCklQ0HYXrGM4OHj5Nf1ik5e6AZ4HdSVvfKMGQ7KoUi39V3biHupGF5SK5Ad
 IjHlGKSfRe8lxghlt2USAd8FuHBRH0o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120064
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VXBkYXRlIHRvIG5ld2VyIGFyY2ggdGVzdHMgd2hpY2ggZXhlcmNpc2UgdGhlIFBNVSBmdW5jdGlv
bmFsaXR5LgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNv
bW0uY29tPgotLS0KIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2FyY2hfdGVzdHMucHkg
fCA0NCArKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzNCBpbnNlcnRpb25z
KCspLCAxMCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlvbmFsL2hleGFn
b24vdGVzdF9hcmNoX3Rlc3RzLnB5IGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfYXJj
aF90ZXN0cy5weQppbmRleCBhNDM3ZTRkNGFhYy4uZTFmOGVhMjEyNWUgMTAwNzU1Ci0tLSBhL3Rl
c3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2FyY2hfdGVzdHMucHkKKysrIGIvdGVzdHMvZnVu
Y3Rpb25hbC9oZXhhZ29uL3Rlc3RfYXJjaF90ZXN0cy5weQpAQCAtNCw2ICs0LDggQEAKICMKICMg
U1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXIKIAoraW1wb3J0IHRocmVh
ZGluZworCiBmcm9tIHFlbXVfdGVzdCBpbXBvcnQgUWVtdVN5c3RlbVRlc3QsIEFzc2V0CiBmcm9t
IHFlbXVfdGVzdC5jbWQgaW1wb3J0IHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVybgogCkBAIC0yMSwx
NyArMjMsMzUgQEAgY2xhc3MgQXJjaFRlc3RzVWFydChRZW11U3lzdGVtVGVzdCk6CiAKICAgICBB
U1NFVF9UQVJCQUxMID0gQXNzZXQoCiAgICAgICAgICJodHRwczovL2dpdGh1Yi5jb20vcXVhbGNv
bW0vcWVtdS1oZXhhZ29uLXRlc3RpbmcvcmVsZWFzZXMvIgotICAgICAgICAiZG93bmxvYWQvdjAu
My4xL2FyY2hfdGVzdHNfdWFydC50YXIuZ3oiLAotICAgICAgICAiMWJhYmE1OWFkMjljMjRhM2Qz
ODA0M2NjOWY2ODQ2ZmQiCi0gICAgICAgICJmZDNmODhlOGI2NzUwMWMxMzcyMjkxNmM2Yzc0NGMz
YyIsCisgICAgICAgICJkb3dubG9hZC92MC4zLjcvYXJjaF90ZXN0c191YXJ0LnRhci5neiIsCisg
ICAgICAgICJhNGNiOTYxZGFkZDQ5OTk4NDI5ZjM3YTFhN2I2YzhjMiIKKyAgICAgICAgIjljZmU4
OGRjNWRjMDgyNjhhODJiMDVkOTlkMDI2ZWJhIiwKICAgICApCiAgICAgQVNTRVRfU0VNSUhPU1RJ
TkdfVEFSQkFMTCA9IEFzc2V0KAogICAgICAgICAiaHR0cHM6Ly9naXRodWIuY29tL3F1YWxjb21t
L3FlbXUtaGV4YWdvbi10ZXN0aW5nL3JlbGVhc2VzLyIKLSAgICAgICAgImRvd25sb2FkL3YwLjMu
MS9hcmNoX3Rlc3RzX3NlbWlob3N0aW5nLnRhci5neiIsCi0gICAgICAgICIzN2I0NjAxNDZlN2Ey
YTY4OThiYTY0NTRkZmVhN2UxYyIKLSAgICAgICAgIjY0MDUzYjMxZThlM2FjZjdjOTdlN2U4MjIw
OWI2YmRhIiwKKyAgICAgICAgImRvd25sb2FkL3YwLjMuNy9hcmNoX3Rlc3RzX3NlbWlob3N0aW5n
LnRhci5neiIsCisgICAgICAgICI0ZmQxOWIzYjk0NDk3OGNlMDU2MzhkOWViMjBiNjg5OSIKKyAg
ICAgICAgIjQ5ZjU3NzI1YTViZjRhM2E1MTE2ZGJmZWIwZDRkOGQ5IiwKICAgICApCiAKKyAgICBk
ZWYgbGF1bmNoX2FuZF93YWl0X2Zvcl9wYXNzKHNlbGYpIC0+IE5vbmU6CisgICAgICAgICIiIgor
ICAgICAgICBSdW4gdGhlIGd1ZXN0IHVudGlsIGl0IHByaW50cyBQQVNTIG9uIHRoZSBjb25zb2xl
LgorCisgICAgICAgIFN0YXJ0IHRoZSBndWVzdCBwYXVzZWQgYW5kIHJlYWQgdGhlIGNvbnNvbGUg
d2hpbGUgcmVzdW1pbmcgaXQuICBUaGlzCisgICAgICAgIHByZXZlbnRzIGEgZnVsbCBjb25zb2xl
IHNvY2tldCBmcm9tIGJsb2NraW5nIHRoZSBndWVzdCB3aGlsZSBpdCBob2xkcworICAgICAgICB0
aGUgQlFMIGFuZCBwcmV2ZW50cyBRTVAgZnJvbSByZXBseWluZy4KKyAgICAgICAgIiIiCisgICAg
ICAgIHNlbGYudm0uYWRkX2FyZ3MoIi1TIikKKyAgICAgICAgc2VsZi52bS5sYXVuY2goKQorICAg
ICAgICByZXN1bWUgPSB0aHJlYWRpbmcuVGhyZWFkKHRhcmdldD1zZWxmLnZtLmNtZCwgYXJncz0o
ImNvbnQiLCksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZGFlbW9uPVRydWUp
CisgICAgICAgIHJlc3VtZS5zdGFydCgpCisgICAgICAgIHRyeToKKyAgICAgICAgICAgIHdhaXRf
Zm9yX2NvbnNvbGVfcGF0dGVybihzZWxmLCAiUEFTUyIpCisgICAgICAgIGZpbmFsbHk6CisgICAg
ICAgICAgICByZXN1bWUuam9pbih0aW1lb3V0PTMwKQorCiAgICAgZGVmIHJ1bl91YXJ0X3Rlc3Qo
c2VsZiwgdGVzdF9uYW1lOiBzdHIsCiAgICAgICAgICAgICAgICAgICAgICAgbWFjaGluZTogc3Ry
ID0gInZpcnQiKSAtPiBOb25lOgogICAgICAgICAiIiIKQEAgLTQ0LDggKzY0LDcgQEAgZGVmIHJ1
bl91YXJ0X3Rlc3Qoc2VsZiwgdGVzdF9uYW1lOiBzdHIsCiAgICAgICAgIHNlbGYudm0uc2V0X2Nv
bnNvbGUoKQogICAgICAgICBzZWxmLnNldF92bV9hcmcoIi1kaXNwbGF5IiwgIm5vbmUiKQogICAg
ICAgICBzZWxmLnNldF92bV9hcmcoIi1rZXJuZWwiLCB0YXJnZXRfYmluKQotICAgICAgICBzZWxm
LnZtLmxhdW5jaCgpCi0gICAgICAgIHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVybihzZWxmLCAiUEFT
UyIpCisgICAgICAgIHNlbGYubGF1bmNoX2FuZF93YWl0X2Zvcl9wYXNzKCkKIAogICAgIGRlZiBy
dW5fc2VtaWhvc3RpbmdfdGVzdChzZWxmLCB0ZXN0X25hbWU6IHN0ciwKICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgbWFjaGluZTogc3RyID0gIlY4MVFBXzEiKSAtPiBOb25lOgpAQCAtNTYs
OCArNzUsNyBAQCBkZWYgcnVuX3NlbWlob3N0aW5nX3Rlc3Qoc2VsZiwgdGVzdF9uYW1lOiBzdHIs
CiAgICAgICAgIHNlbGYudm0uc2V0X2NvbnNvbGUoc2VtaWhvc3Rpbmc9VHJ1ZSkKICAgICAgICAg
c2VsZi5zZXRfdm1fYXJnKCItZGlzcGxheSIsICJub25lIikKICAgICAgICAgc2VsZi5zZXRfdm1f
YXJnKCIta2VybmVsIiwgdGFyZ2V0X2JpbikKLSAgICAgICAgc2VsZi52bS5sYXVuY2goKQotICAg
ICAgICB3YWl0X2Zvcl9jb25zb2xlX3BhdHRlcm4oc2VsZiwgIlBBU1MiKQorICAgICAgICBzZWxm
LmxhdW5jaF9hbmRfd2FpdF9mb3JfcGFzcygpCiAKICAgICBkZWYgdGVzdF9leGNlcHRpb25zKHNl
bGYpIC0+IE5vbmU6CiAgICAgICAgICIiIlRlc3RzIGV4Y2VwdGlvbiBkZWxpdmVyeSBmb3IgdHJh
cCBpbnN0cnVjdGlvbnMsIHByaXZpbGVnZQpAQCAtMTI4LDYgKzE0NiwxMiBAQCBkZWYgdGVzdF9o
dnhfY29udGV4dChzZWxmKSAtPiBOb25lOgogICAgICAgICAiIiIKICAgICAgICAgc2VsZi5ydW5f
dWFydF90ZXN0KCJ0ZXN0X2h2eF9jb250ZXh0IikKIAorICAgIGRlZiB0ZXN0X3BtdShzZWxmKSAt
PiBOb25lOgorICAgICAgICAiIiJUZXN0cyB2ODUgUE1VIHJlZ2lzdGVyIGFjY2VzcyBhbmQgZXZl
bnRzIGZvciBwYWNrZXRzLCBtZW1vcnksCisgICAgICAgIEhWWCwgZ3Vlc3QgbW9kZSwgYW5kIHVz
ZXIgbW9kZS4KKyAgICAgICAgIiIiCisgICAgICAgIHNlbGYucnVuX3NlbWlob3N0aW5nX3Rlc3Qo
InRlc3RfcG11IiwgbWFjaGluZT0iVjg1UUFfMSIpCisKIAogaWYgX19uYW1lX18gPT0gIl9fbWFp
bl9fIjoKICAgICBRZW11U3lzdGVtVGVzdC5tYWluKCkKLS0gCjIuMzQuMQoK

