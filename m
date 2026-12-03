Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34729606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wdwy1/P0;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CR66w7nH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYudY-0005vk-Lm; Wed, 02 Dec 2026 19:25:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudW-0005ud-FL
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudT-0005kg-UT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:22 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306L4a1791649
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=; b=Wdwy1/P0ZHFD9HSZ
 UYn8Wz3B1ATmeu7Ds+cg7JIqHWOX0qOITDQ2gZ/js5xMI8Sw9VmTHzxebMmJjOt6
 06RJoJujKcucEzhOTPBHrVPn1Qxgb3bZSsq2yYV3842GDkqR4hmysY9jHkHuE6wz
 70f0rb3BmzRUg7cONBnT8coPPAz86hingPCtJyQA0penEBUSL2HQFbz/WdytePNR
 vrpo4I0g+yRHdDVJOWql1R4V3x/n8IBpW2U5i+2w/NJA5/j7feZLD/j9cEHZL7Db
 avCWRbJyng2JZyJrrLS+xBLjWWiU31a52YvBtDpfBHOdupcFg0nMF2b79z4ZFHiA
 f71p0A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypab0x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso15997638eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257517; x=1796862317; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=;
 b=CR66w7nHmn2IBY/hcqrR/T5VSGNugEC2IUHBXV0amGYpCjcyiDDpMoNfjOZ/1AU1ej
 TE3fun2p/66F/g6EeQkwvmXMRtqFrAqy/Q/Vzl9UE/Kc3NUmlO89y2LDaDN8ojJcPSYy
 /u1uqCesIEnmw/dlXIUMyASe7W2MqrtS1NRL5hbdRLKYXILEgAPsopPK41SXn9g4PM2N
 0n0IB+cl8sN1saEuVd6OHrstJD/UBhZ8n8TkItI0v0SNWbVlvC8yN875NUUeWxJQxhHe
 ptb3C+Dd3Tgu7QotvKBMlMJs0mq6lPMpj5YHsvfTWrEGtxQgdQx8jYp3nHayoeZ99+Z2
 uULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257517; x=1796862317;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=;
 b=MBxNM3SMYNl5vLU2pAwhopO//ZHt+PV4nAhbL8E/v5lAmugl52gwKfg1VmyHkz5IFG
 Yj3z2ZKt3pR+r94W0bctPmBEz0HFkULhWw/G07CW7ZTQYwC5cycEo06VZlcGxRVv/JBT
 Y4ssAYMLdEcoyB2us+7a6F6p273u9c6zGZ0BNgjYTHIpp1EtkqMQjk1tIliHuNE9ETdR
 FCovSe5nqj9nxc0cHKKRJZu7VxCe3ltFWtLmzMNC22UVa9I1zx0BeRsAvLYNUj6qlQdr
 M97bPMjarxSJN+G3q0KWf3zUKix6kw3W+jxn/6hQfVbANfeXbZOSbXKe2Kdi6cLd3KkG
 zdiA==
X-Gm-Message-State: APuU4Z/tNCgF1u/9H9YG5ZSbeR7/lHJEhFYiM1R/I9gBxag0Aeud+hdH
 OSOH6fsEDwjsZVL25AyHPRENSDuIHCPjHSKlRDk63XLKdOPxghE5fcplGPiWB2yItUKUf/WNQ8k
 zRtFm9iIx7HFWyAJthKGWnlbL92x0tRxxrErQ/v2Df1ITeeQopNAmIwVmLMOBE/9kFA==
X-Gm-Gg: AZFdTZevub/TXux2mqYsTREgtGJ/qYcGrMAxE8PJ09e7tjU/HK8keFj649RLAZvaQiP
 +x3WyOrR6W6VPkldmqsGoU6nURvgbLJpQn8MTiArDhuPdVDz5Dq+QvX0gBMAvaAar+MmjZRRRhC
 +O+pHyRIe3KJI+yCONgCtWWjaZSs5m/lOiJN0c8jWFg+F4ZNgImaE+gD3+ZeBrAry//hLzLeC73
 B03K952Rh+pw+93NQ9iVwGrn9HSIww+Z+GFbMpklb7/Ak9sq0tdMNYP4it1pI2aAr1J0qaFY3NY
 LY6srB4qhiRMbteheq5QVTj4mZ0GQxb/5C2NZPZeE0GQJyiLQrz1QcUMeetxcjSo2YhuDYbisbl
 gcuGWYzTFEvBmjcH3LARgIlEMYaYNWqc9X7irv9CJY+58dlzadXIzABhDb1tPNeHGRKOaBoZMr5
 NdrbzWJ2M+VHBpyp1zcL/d9w==
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id
 5a478bee46e88-386b52636aemr33105893eec.41.1796257516968; 
 Wed, 02 Dec 2026 16:25:16 -0800 (PST)
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id
 5a478bee46e88-386b52636aemr33105865eec.41.1796257516025; 
 Wed, 02 Dec 2026 16:25:16 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:15 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 1/6] roms: add hexagonMVM submodule and minivm
 build
Date: Wed,  2 Dec 2026 16:25:08 -0800
Message-Id: <20261203002513.2619922-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
References: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX18dZMTPsO/ut
 WF9ukosLjMAR81K3lzzjGlVtwds6ZK14Wfo4k3E8VlC8mbi5y4FLU7KGC678x4mf1TwHHwA8ZoQ
 LvAdrfMa9wQZegLbfHgHkqkI1HURDJI=
X-Proofpoint-GUID: 2FyJdwakPfNK3HYwnyh_k0njtmh6IY1l
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10b6ee cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Ob4EKmmQrAjYPEsNCAQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 2FyJdwakPfNK3HYwnyh_k0njtmh6IY1l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX30r81ew+dzOe
 qMfogYqIdsUxivlCyTISuBt/T0aAFhabwe7X6e9LfYIr3Xttzm696E3qvJGyLV9cLOImUuvZuoJ
 gq7e3uRiHKuC2gNp3YmE4R06zQoHWpnQZha2LSvrUUzVrtmIvh7ZjP0khMBrPa/hEy4Ipki5bbm
 hcZRc+Jm0Xx0H7Mjh2DJlAp55DjP5PLltZGwXUM7X7wMmc1LY7OYiPdPGUxJ/ebcDPWA90uk/78
 GQzdNL+hJ4iBtgQ0YFGKDhgXiCtgVtC0LvCdrjhYfU7FJ33HsNBNvKNF17YSS5GUsrsWr4q59nT
 Eap0/jHyf9BA9PFW5yDmuM1cv4unuYHTQd2W/zhDYyFWn4WTc4HxHUcQsfEdSyekqqCtMGqiTuf
 /dJB39QWkE7EW+57rQEa7ZuCtTpo5dE7Zg5sgQ2d8L6f1dcWIOKCzzaHvqrHjkhg/XBnjDIPbjY
 k49F+s/2B+KdovWrLEw==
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

bWluaXZtIGlzIGEgSGV4YWdvbiBWaXJ0dWFsIE1hY2hpbmUgbW9uaXRvci4KCkJ1aWxkIGl0IHdp
dGg6CgogIG1ha2UgLUMgcm9tcyBoZXhhZ29uLW1pbml2bS08bWFjaGluZT4KClRoaXMgbmVlZHMg
dGhlIFJ1c3QgbmlnaHRseSB0aGF0IGhleGFnb25NVk0gcGlucyBhbmQgbGxkIGNhbGxlZApoZXhh
Z29uLXVua25vd24tbm9uZS1lbGYtbGQubGxkIGluIFBBVEguCgpSZXZpZXdlZC1ieTogUGllcnJp
Y2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2Zm
LWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogTUFJTlRB
SU5FUlMgICAgIHwgIDEgKwogLmdpdG1vZHVsZXMgICAgIHwgIDMgKysrCiByb21zL01ha2VmaWxl
ICAgfCAyNiArKysrKysrKysrKysrKysrKysrKysrKysrKwogcm9tcy9oZXhhZ29uTVZNIHwgIDEg
KwogNCBmaWxlcyBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxNjAwMDAg
cm9tcy9oZXhhZ29uTVZNCgpkaWZmIC0tZ2l0IGEvTUFJTlRBSU5FUlMgYi9NQUlOVEFJTkVSUwpp
bmRleCBhZDlkZmM0Mzg5OC4uZTM1YzhkODY1YTAgMTAwNjQ0Ci0tLSBhL01BSU5UQUlORVJTCisr
KyBiL01BSU5UQUlORVJTCkBAIC0xMzk5LDYgKzEzOTksNyBAQCBGOiBkb2NzL2RldmVsL2hleGFn
b24tc3lzLnJzdAogRjogcGMtYmlvcy9oZXhhZ29uKgogRjogcm9tcy9oZXhhZ29uLWh5cGVydmlz
b3IKIEY6IHJvbXMvaGV4YWdvbi1oeXBlcnZpc29yLXZlcnNpb24KK0Y6IHJvbXMvaGV4YWdvbk1W
TQogCiBMb29uZ0FyY2ggTWFjaGluZXMKIC0tLS0tLS0tLS0tLS0tLS0tLQpkaWZmIC0tZ2l0IGEv
LmdpdG1vZHVsZXMgYi8uZ2l0bW9kdWxlcwppbmRleCA3MDQyYjU5OWY2NS4uMWE5OWIyNjk5NGUg
MTAwNjQ0Ci0tLSBhLy5naXRtb2R1bGVzCisrKyBiLy5naXRtb2R1bGVzCkBAIC00OCwzICs0OCw2
IEBACiBbc3VibW9kdWxlICJyb21zL2hleGFnb24taHlwZXJ2aXNvciJdCiAJcGF0aCA9IHJvbXMv
aGV4YWdvbi1oeXBlcnZpc29yCiAJdXJsID0gaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVj
dC9oZXhhZ29uLWh5cGVydmlzb3IuZ2l0Citbc3VibW9kdWxlICJyb21zL2hleGFnb25NVk0iXQor
CXBhdGggPSByb21zL2hleGFnb25NVk0KKwl1cmwgPSBodHRwczovL2dpdGxhYi5jb20vcWVtdS1w
cm9qZWN0L2hleGFnb25NVk0uZ2l0CmRpZmYgLS1naXQgYS9yb21zL01ha2VmaWxlIGIvcm9tcy9N
YWtlZmlsZQppbmRleCBiY2RlNjgzNTg1MS4uNmVkY2EyYjk1MzMgMTAwNjQ0Ci0tLSBhL3JvbXMv
TWFrZWZpbGUKKysrIGIvcm9tcy9NYWtlZmlsZQpAQCAtNzUsNiArNzUsMTIgQEAgZGVmYXVsdCBo
ZWxwOgogCUBlY2hvICIgIHFib290ICAgICAgICAgICAgICAtLSB1cGRhdGUgcWJvb3QiCiAJQGVj
aG8gIiAgaHBwYS1maXJtd2FyZSAgICAgIC0tIHVwZGF0ZSAzMi0gYW5kIDY0LWJpdCBocHBhIGZp
cm13YXJlIgogCUBlY2hvICIgIGhleGFnb24tcWNzNjQ5MC1jZHNwIC0tIHVwZGF0ZSBIMiBmaXJt
d2FyZSBmb3IgcWNzNjQ5MC1jZHNwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXFjczY0OTAt
Y2RzcCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBxY3M2NDkwLWNkc3AiCisJQGVjaG8g
IiAgaGV4YWdvbi1taW5pdm0tc204OTc1LW5zcCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZv
ciBzbTg5NzUtbnNwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNhODc3NXAtY2RzcCAtLSB1
cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBzYTg3NzVwLWNkc3AiCisJQGVjaG8gIiAgaGV4YWdv
bi1taW5pdm0tc2M4NDgweHAtbnNwMCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBzYzg0
ODB4cC1uc3AwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNhODc5N3AtbnNwMCAtLSB1cGRh
dGUgbWluaXZtIGZpcm13YXJlIGZvciBzYTg3OTdwLW5zcDAiCisJQGVjaG8gIiAgaGV4YWdvbi1t
aW5pdm0tc2ltIC0tIHVwZGF0ZSBtaW5pdm0gZmlybXdhcmUgZm9yIHRoZSBzaW0gbWFjaGluZSIK
IAlAZWNobyAiICBoZXhhZ29uLXNtODk3NS1uc3AgLS0gdXBkYXRlIEgyIGZpcm13YXJlIGZvciBz
bTg5NzUtbnNwIgogCUBlY2hvICIgIGhleGFnb24tc2E4Nzc1cC1jZHNwIC0tIHVwZGF0ZSBIMiBm
aXJtd2FyZSBmb3Igc2E4Nzc1cC1jZHNwIgogCUBlY2hvICIgIGhleGFnb24tc2M4NDgweHAtbnNw
MCAtLSB1cGRhdGUgSDIgZmlybXdhcmUgZm9yIHNjODQ4MHhwLW5zcDAiCkBAIC0yNDcsNiArMjUz
LDI2IEBAIGhleGFnb25faDJfY29tbW9uX2ZsYWdzID0gVVNFX1BLVz0wIFRBUkdFVD1vcHQgTlVM
TF9BTkdFTF9UUkFQPTEgXAogCUgyS19HSVRfQ09NTUlUX0xPTkc9MHgkKEgyS19DT01NSVQpIFwK
IAlKRkxBRz0taiQoc2hlbGwgbnByb2MpCiAKKyMgTmVlZHMgdGhlIFJ1c3QgdG9vbGNoYWluIHBp
bm5lZCBieSBoZXhhZ29uTVZNIGFuZCBhIEhleGFnb24gTExWTSBsaW5rZXIgb24KKyMgUEFUSC4g
IFRoZSBwaW5uZWQgdG9vbGNoYWluIGlzIG5hbWVkIGluIGhleGFnb25NVk0vcnVzdC10b29sY2hh
aW4udG9tbC4gZ2V0CisjIGl0IHdpdGggcnVzdHVwLCBlLmcuICJjZCByb21zL2hleGFnb25NVk0g
JiYgcnVzdHVwIHRvb2xjaGFpbiBpbnN0YWxsIi4KK2hleGFnb25fbWluaXZtIDo9IGhleGFnb24t
bWluaXZtLXFjczY0OTAtY2RzcCBoZXhhZ29uLW1pbml2bS1zbTg5NzUtbnNwIFwKKwloZXhhZ29u
LW1pbml2bS1zYTg3NzVwLWNkc3AgaGV4YWdvbi1taW5pdm0tc2M4NDgweHAtbnNwMCBcCisJaGV4
YWdvbi1taW5pdm0tc2E4Nzk3cC1uc3AwIGhleGFnb24tbWluaXZtLXNpbQorCisuUEhPTlk6ICQo
aGV4YWdvbl9taW5pdm0pCitoZXhhZ29uLW1pbml2bS1xY3M2NDkwLWNkc3A6IG1pbml2bV9sb2Fk
X2FkZHIgPSAweDg4ZjAwMDAwCitoZXhhZ29uLW1pbml2bS1zYTg3NzVwLWNkc3A6IG1pbml2bV9s
b2FkX2FkZHIgPSAweDliODAwMDAwCitoZXhhZ29uLW1pbml2bS1zYzg0ODB4cC1uc3AwOiBtaW5p
dm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc2E4Nzk3cC1uc3AwOiBt
aW5pdm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc204OTc1LW5zcDog
bWluaXZtX2xvYWRfYWRkciA9IDB4OWI5MDAwMDAKKyQoaGV4YWdvbl9taW5pdm0pOiBoZXhhZ29u
LW1pbml2bS0lOgorCSQoTUFLRSkgLUMgaGV4YWdvbk1WTSBtaW5pdm0gXAorCQkkKGlmICQobWlu
aXZtX2xvYWRfYWRkciksTUlOSVZNX0xPQURfQUREUj0kKG1pbml2bV9sb2FkX2FkZHIpKQorCWNw
IGhleGFnb25NVk0vdGFyZ2V0L2hleGFnb24tdW5rbm93bi1ub25lLWVsZi9yZWxlYXNlL21pbml2
bSBcCisJCS4uL3BjLWJpb3MvaGV4YWdvbl9taW5pdm1fJChzdWJzdCAtLF8sJCopCisJY2htb2Qg
LXggLi4vcGMtYmlvcy9oZXhhZ29uX21pbml2bV8kKHN1YnN0IC0sXywkKikKKwogLlBIT05ZOiBo
ZXhhZ29uLXFjczY0OTAtY2RzcCBoZXhhZ29uLXNtODk3NS1uc3AgXAogCWhleGFnb24tc2E4Nzc1
cC1jZHNwIGhleGFnb24tc2M4NDgweHAtbnNwMCBoZXhhZ29uLXNhODc5N3AtbnNwMCBcCiAJJCho
ZXhhZ29uX2gyX2Jvb3RlcnMpICQoaGV4YWdvbl9oMl9sb2FkbGludXgpCmRpZmYgLS1naXQgYS9y
b21zL2hleGFnb25NVk0gYi9yb21zL2hleGFnb25NVk0KbmV3IGZpbGUgbW9kZSAxNjAwMDAKaW5k
ZXggMDAwMDAwMDAwMDAuLmU3MWMxNDk3M2U5Ci0tLSAvZGV2L251bGwKKysrIGIvcm9tcy9oZXhh
Z29uTVZNCkBAIC0wLDAgKzEgQEAKK1N1YnByb2plY3QgY29tbWl0IGU3MWMxNDk3M2U5ZmU5ZTM2
MjM4YjI3YTY3OTRkZjRlMDcwMTc1MWEKLS0gCjIuMzQuMQoK

