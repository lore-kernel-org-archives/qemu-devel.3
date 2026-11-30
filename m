Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF8D606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEBsWXdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ais2p6CC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67j-0002bC-5P; Mon, 30 Nov 2026 13:29:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67Q-0002OX-5g
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67O-0006O4-0O
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:51 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmVg34128976
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xq5poDGFJLd6VmclShV3pgYu2N/FjjMtSVbXsWWylLo=; b=bEBsWXdPx3Wgtj2q
 uAzcayy9jty3QB7xgUXO3OyiZShW9QnA5gHmGQNH+V/I0NnTcJ4+DFu5JkBa6039
 TC75BTW6NlLTr1W2SKoidy9bAYVTerpzdWelawtPQb/lbTSnHLMmrnDPLIuIiL/Z
 6McObz8nKW7OGhA902/kbtpb8TESsEdfeU6cadkyQARfxtslYbVHbpc2/MwoYk1H
 zyxt4DPAKc3epjgrAPQ4/bzrI3vwK2Q6G0DsjFHfyaQuP/XEeYu9jRK+g/wzxLGI
 aAg8vqFz16MW0UMqcj2wG/+N6/OXKaO1wSd426Y0XSXaiwCljf8tXD2KkF2rvf9e
 8qmeDw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpk6qn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:47 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5bbedcdafso554c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063326; x=1796668126; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xq5poDGFJLd6VmclShV3pgYu2N/FjjMtSVbXsWWylLo=;
 b=ais2p6CCaH7bm9bH5XH8PzX+z3T2RtSLjl/Kr1RJddtGrXkxr1tpx0aMFluam0zSCk
 s3hd8Ers6jC0UXqBx60AbBQ5QOaF6CXIfiLI9w39TU8GWkqwy7SlJsK5/S1QJiUKgT5s
 m4wTSnO0p6WXFII5V91hs7Ol7IiucICPP+1frEa/nlL9K89fDwp8ZI9tFHiVWkyKkBUh
 yOPVai5dSKmyUeoyrJiv30qnlSlrFAYVJ2oCDiyO7sWlCKxHVbCmxhygttKiKafebi5V
 Ofons53WXPh1Y5g1eb76gbORHsCTAZMiusT2NI7DP2nd+/p1t+DEGxFvRTHUe2XJ9o72
 c7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063326; x=1796668126;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xq5poDGFJLd6VmclShV3pgYu2N/FjjMtSVbXsWWylLo=;
 b=ynoT+dDcNbwH6mhUnReOTdLagRyupNYaBoylfSoq5b9EvFg85cWnLnpOJ/0xbiy4Fv
 WEaQZRggBH71cQNp+4pV0MEOUM2ptH3i12VsRKg173/cK615gFLJy0SErfUmtFpSmtjD
 04Fnv6DF6swAGoUy9uG/Iiee3zvfBkWpUcOwpfIZzzfTjq2stORl9vOl443TeVikvpqj
 QG1/t3BfwBIa4ZinnpWJqlCHaVyhHWWgGO0xTKFxRXvGVXF3rAFuZqZ5GDvEPxAbBD0g
 5/KK+h7j+99rKds+RPEHv9mz3GIVw5J0oykDBFRlD9L5gKJ9W3578Ne+5WI0TONAf2xG
 RzsA==
X-Gm-Message-State: APuU4Z/WpAEQJL/tvkW8dRT+5fTCpagip2gx5hKB66a1fsWc+FFmJNB3
 6zwNA3gcG7fjSPTdwbZyDUMUg8GN3eBtruIsm0XRwVnnk/MH3UKSMtiDVGcdKCeWCkbO1p8ocUs
 gWopKIcX6YvvCiGtIGncHW9TuTC2vX4/TtXvAP0X6ZEaJVUN6fdY0SmWP/Tas0sIegA==
X-Gm-Gg: AZFdTZeFP0ck5JNA9vqQhJ42yndIeRUjQaNW5rxez1ygqI1vAcUtihsDiHcuE3qkuBg
 RMpB7IHadcSjbXLhn4Y7lNVVqNg3WT3dzLQHK6y1+MRR/bLHlIhvPCAbIOTcS9VqpC0aWyzmH5m
 0m4nFyRw7LNW+0Pl2Rq2124AsZdNW5KPeXaQqpUN4+PYvAL4Z4RlFjHa88CKNkXtY5TbTRKUib8
 gpDZ2kLN22cJmBM4NrrwOIucyrpd7Q75n9WEBu3u10ka7c226KCcwEsxxKAVUGDA/5w6QkpUXsL
 lHfhEdejQHrwlOp3h2tkwZOD5VX+Tf87W7iCoIII6SvyO2VvZcvVkkFRIPO+ssBcdwh4X1H9h9L
 B4bLeGINmsDrbzogfnb7s9qTGkgMZ/ZlZZ6wjjb7qICXpYFxHmiDJs8mI1EqxNOioxPslMMFqAk
 BTvdAgRxE9B8KlO7xoviL8
X-Received: by 2002:a05:7022:ea54:b0:193:9aa3:474c with SMTP id
 a92af1059eb24-1b56d7cf637mr25873695c88.21.1796063326281; 
 Mon, 30 Nov 2026 10:28:46 -0800 (PST)
X-Received: by 2002:a05:7022:ea54:b0:193:9aa3:474c with SMTP id
 a92af1059eb24-1b56d7cf637mr25873672c88.21.1796063325711; 
 Mon, 30 Nov 2026 10:28:45 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:44 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 6/7] target/hexagon: raise decode failures at the faulting
 packet
Date: Mon, 30 Nov 2026 10:28:33 -0800
Message-Id: <20261130182834.3899244-7-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: B66lq7Hh69iRvFrgGwMDZjcHs_syWl_W
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0dc05f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BJZ_eTHKON5vc81CckUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX2fctBiVk27Jv
 LBVNdY8JIkUaRlwkNrflTXsFJxR9SVHoKjUylEXjxzAupybhf4c2U3EuvZbNHv1MdKNYXuxAbLE
 dD6AIxQ/ot1ZVfYf1V+IDkm1Ou4XCbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX2yrVTdwhXkNr
 m14mQNBivN0xRafv5RZdBs5eHYgXJCqeWtD5AUo1mYsdw4soYqeWK6x8XZGjIoCoFC8ur/LGWf4
 84ylgDoMcoglKK/8Y0kykflLKZrVu13f+ZkVtIfe0NAspeRiWq/yZa2Nu8jbMA+0Q5XzT2WjE5Q
 HeGDHqkuKc43UCYPB6D+GsjbN3D3iOuA4Xat424piKp5W9bhR5GRxLTke6saLfITmvGhvemyglC
 wjKML/7ElhCdZMcxKasBd0NXJfrfzJRnn/P/fFkhIveL5VmE6neCcRFcGBjwYN8dUt35h6GpbNo
 p1tU9l/y3YMeepJiOhW1yGlghbzlQWWliFJtpY+SF/KNwRKfl+0vkSXVARz/pqj9T3Cd9D98uZa
 2XBfZGoon3WDCxKKC4F3cqRYXUyVnXkM9KWELak58tpwncJnBZF48N8qTlec4Ozax64RN0/8uvW
 Hs6mnVaEByttUdVuGwA==
X-Proofpoint-GUID: B66lq7Hh69iRvFrgGwMDZjcHs_syWl_W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBndWVzdCBoYW5kbGVyIGZvciBhbiBpbnZhbGlkIHBhY2tldCBvciBvcGNvZGUgc2tpcHMgdGhl
IHBhY2tldCBieQphZHZhbmNpbmcgRUxSIHBhc3QgaXQuICBnZW5fZXhjZXB0aW9uX2RlY29kZV9m
YWlsKCkgcmFpc2VkIHRoZSBleGNlcHRpb24KYXQgdGhlIGFkZHJlc3MgYWZ0ZXIgdGhlIHBhY2tl
dCB3b3Jkcywgc28gdGhlIGhhbmRsZXIgc3RlcHBlZCBvdmVyIHRoZQpwYWNrZXQgdGhhdCBmb2xs
b3dlZCBhcyB3ZWxsLiAgSW4gc3lzdGVtIG1vZGUgcmVwb3J0IHRoZSBhZGRyZXNzIG9mIHRoZQpm
YXVsdGluZyBwYWNrZXQuICBsaW51eC11c2VyIGtlZXBzIHJlcG9ydGluZyB0aGUgYWRkcmVzcyBh
ZnRlciB0aGUgd29yZHMsCndoaWNoIGlzIHdoZXJlIHRoZSBpbnZhbGlkIGVuY29kaW5nIHRlc3Rz
IHJlc3VtZS4KClRoaXMgZW5hYmxlcyB0aGUgbGxzY19vbl9leGNwIHN5c3Rlc3QuCgpSZXZpZXdl
ZC1ieTogUGllcnJpY2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29t
PgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+
Ci0tLQogdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMgICAgICAgICAgICAgICAgfCAxMyArKysr
KysrKysrKy0tCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9zeXN0ZXN0cy5weSB8ICA1
ICsrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMgYi90YXJnZXQvaGV4YWdv
bi90cmFuc2xhdGUuYwppbmRleCAyNDYxYjAwNjRhMi4uZjEwZmMyYzgzOTAgMTAwNjQ0Ci0tLSBh
L3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jCisrKyBiL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0
ZS5jCkBAIC0yNzEsMTMgKzI3MSwyMiBAQCB2b2lkIGhleF9nZW5fZXhjZXB0aW9uX2VuZF90YihE
aXNhc0NvbnRleHQgKmN0eCwgaW50IGNhdXNlKQogICovCiBzdGF0aWMgdm9pZCBnZW5fZXhjZXB0
aW9uX2RlY29kZV9mYWlsKERpc2FzQ29udGV4dCAqY3R4LCBpbnQgbndvcmRzLCBpbnQgY2F1c2Up
CiB7Ci0gICAgdGFyZ2V0X3Vsb25nIGZhaWxfcGMgPSBjdHgtPmJhc2UucGNfbmV4dCArIG53b3Jk
cyAqIHNpemVvZih1aW50MzJfdCk7CisgICAgdGFyZ2V0X3Vsb25nIG5leHRfcGMgPSBjdHgtPmJh
c2UucGNfbmV4dCArIG53b3JkcyAqIHNpemVvZih1aW50MzJfdCk7CisjaWZkZWYgQ09ORklHX1VT
RVJfT05MWQorICAgIHRhcmdldF91bG9uZyBmYWlsX3BjID0gbmV4dF9wYzsKKyNlbHNlCisgICAg
LyoKKyAgICAgKiBBIGd1ZXN0IGhhbmRsZXIgc2tpcHMgdGhlIHBhY2tldCBieSBhZHZhbmNpbmcg
RUxSLCBzbyBpdCBtdXN0IGJlIHRoZQorICAgICAqIGFkZHJlc3Mgb2YgdGhlIGZhdWx0aW5nIHBh
Y2tldCBhbmQgbm90IHRoZSBvbmUgYWZ0ZXIgaXQuCisgICAgICovCisgICAgdGFyZ2V0X3Vsb25n
IGZhaWxfcGMgPSBjdHgtPmJhc2UucGNfbmV4dDsKKyNlbmRpZgogCiAgICAgZ2VuX2V4ZWNfY291
bnRlcnMoY3R4KTsKICAgICB0Y2dfZ2VuX21vdmlfdGwoaGV4X2dwcltIRVhfUkVHX1BDXSwgZmFp
bF9wYyk7CiAgICAgZ2VuX3ByZWNpc2VfZXhjZXB0aW9uKGNhdXNlLCBmYWlsX3BjKTsKICAgICBj
dHgtPmJhc2UuaXNfam1wID0gRElTQVNfTk9SRVRVUk47Ci0gICAgY3R4LT5iYXNlLnBjX25leHQg
PSBmYWlsX3BjOworICAgIGN0eC0+YmFzZS5wY19uZXh0ID0gbmV4dF9wYzsKIH0KIAogc3RhdGlj
IGludCByZWFkX3BhY2tldF93b3JkcyhDUFVIZXhhZ29uU3RhdGUgKmVudiwgRGlzYXNDb250ZXh0
ICpjdHgsCmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9zeXN0ZXN0
cy5weSBiL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X3N5c3Rlc3RzLnB5CmluZGV4IGY5
OTc1NjNiYWNhLi40MTMwYzFiNGVlMSAxMDA3NTUKLS0tIGEvdGVzdHMvZnVuY3Rpb25hbC9oZXhh
Z29uL3Rlc3Rfc3lzdGVzdHMucHkKKysrIGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3Rf
c3lzdGVzdHMucHkKQEAgLTkyLDYgKzkyLDExIEBAIGRlZiB0ZXN0X2ZyYW1lbGltaXQoc2VsZik6
CiAgICAgICAgIGV4Y2VwdGlvbiBhdCB0aGUgYWxsb2NmcmFtZSBwYWNrZXQuIiIiCiAgICAgICAg
IHNlbGYucnVuX2V4aXRfemVybygiZnJhbWVsaW1pdCIpCiAKKyAgICBkZWYgdGVzdF9sbHNjX29u
X2V4Y3Aoc2VsZik6CisgICAgICAgICIiIkFuIGV4Y2VwdGlvbiBiZXR3ZWVuIGEgbG9hZC1sb2Nr
ZWQgYW5kIHRoZSBzdG9yZS1jb25kaXRpb25hbAorICAgICAgICBjbGVhcnMgdGhlIHJlc2VydmF0
aW9uLiIiIgorICAgICAgICBzZWxmLnJ1bl9leGl0X3plcm8oImxsc2Nfb25fZXhjcCIpCisKICAg
ICBkZWYgdGVzdF9hY2Nlc3Moc2VsZik6CiAgICAgICAgICIiImFjY2VzcyBjaGVja3MgUl9PS3xX
X09LIG9uIF90ZXN0ZmlsZV9hY2Nlc3MuIiIiCiAgICAgICAgIHRlc3RmaWxlID0gc2VsZi5zY3Jh
dGNoX2ZpbGUoIl90ZXN0ZmlsZV9hY2Nlc3MiKQotLSAKMi4zNC4xCgo=

