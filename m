Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9D3606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eszT3T1n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WV0vzfMC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMh-00069W-CT; Sat, 12 Dec 2026 10:50:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMb-00064q-96
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:22 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMY-0005RB-CG
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:20 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Z7A733731
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZjeY8vOk+BFUAySih12u18vBsCQ0blJug03R41RO8aE=; b=eszT3T1nddRMdR6e
 lDEx/1yVnSCCRnm2BHxkCHmZ5RwyTFHLbuQbcnX8wEP1orQzZ/TljiPS6WZfYjqT
 Gdl4QKplO3WfXR2h0JNLZGc/eJARUKhIuxB08bpWR3adoohd+bYqwyyXCu/hEMpO
 QoF9OBVFICwQABjsim3Y+9PveoTRyNA6Fra8ijh7qtJXKpsqkxhaXj36nzg/n9t+
 tvsnJT2B6HaxUREoxuBCXJqPnVaHn8gE10xL1+RIFQZKVwSgejJVoUOjhmJsd3Xy
 0/+WQgd87M1xsNIYsWMr+jU3U7X806QTZCwvJJhYGqQmKfZvZhDS4jEDQ5vEnE7l
 Od+KRQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqs0c9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3425098ae4bso2121393eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090616; x=1797695416; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZjeY8vOk+BFUAySih12u18vBsCQ0blJug03R41RO8aE=;
 b=WV0vzfMChSOtqkKYbkf1Uu0DQQBkZsmylIF2+Y/KiieFmkiIM50dmLF24Fp5krhAZl
 ciYkT1raby2ME6Qes91JGDaNVC3s0h0a7Fm8+FDAq1XE6eUnXdntsYHiB/XVzAHCiJvq
 V2t33N63UPYcdxBUVJGuInb8g34jsnDskYX0uhE6fgXyk1vhtfGlOvNKmnXM3A3RXTJ9
 mnNUcItzEApskPnBO8+gSjHecKdPxBiXBbi81Q1zWhpWrf2QdZrZ6MsWi4fmvfgnNFtn
 72vlQ26Wz9/OX+WHJSj41rrC8ZIvEjBh8yXR66KAs1hydxvDR4eRFeQThxiC+p6smPoW
 mQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090616; x=1797695416;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZjeY8vOk+BFUAySih12u18vBsCQ0blJug03R41RO8aE=;
 b=23yj1cv+L9cVTk/p/6VcrpsS8lfMHEFeFPLbusiWAnfAYBkPUTlqis2LBA2uLjrqCk
 l34wN49jGhAWoNRNt9EVy+zPvHePwNI1L0v5I6M/V8rd12yLUeFHnqjNrQOFw2Fv8y8x
 3CsvSwMQHaovsW7EmTaHrxZKzcUpPFUvOu+HDqd97esGQnkdoXPOTH/MhS/A8ZnZHgqe
 JNQ/nH/D4fPzSFWHMvk/PQa2NOzj8zu+DnnAgczTlQ3iZ9roLhuGAI66kO3tpKpmPo6d
 ysbwVOgnDql8I9hir9MUvl9yx8CiOjAp5YANYl49jb3Nh2flgfhQnH0hMZH8tahY//iL
 2SVw==
X-Gm-Message-State: AB4q+uEGOhYkuuL09c48E/UhkYpnHHG+80liX9CCZwQIcnbVdR+ZGlEY
 VZjS+GH7e79IJWDcMTRzqn1nXMPTD9EmrGBwuvwCERPh5Kd5L/wrxNl2hwpFc3asCiR/KE+732E
 HEP2yvqtffTCMBxJNEdKRKToXDCW9AbqNstVuSNo8W3j8ASH9bjDMyKeb8WeUMjwb3w==
X-Gm-Gg: AZFdTZfOszWy3mxYSpwCPSXHdX2UBpRk4gCod08204tbDd76WoNvJ358zNu3DNlExY/
 1G8Ki55cQOI4AjPKqhyRa9ot84QXpRopMevi/RwNhRCTikt5ubD47iFwF3PCxLWVsQ0dJmpGBU6
 Syltwt2Pd6socckeYsjBzUS49r1i5QJZ5IvlKNfC43hojMRxN5rDHZD7BJ/lHQ4FcGe5DjX54sJ
 34bfoq552HWjMzEOeKR3bJtUvSSkOtkXiQ/RNegp0ORxaj8k/qP/ClFA31QRqOqaWu9ey7fbZn6
 f69Azz18eBHy8gnCZXWsY51JSufzCl2Q6jAPTNPcCvtE04cQupkd00nb1VcGqmJe4rkSZpxsvd6
 r/7e5VuZ2Qk5ibmdJ4xR07FYLTBG1f4PEMjowTn2qIvolBGleURQ+2tT2KA8ImdPfspJTP0QuLy
 W7olIYQ9Tg5x4gTrar5Vnt
X-Received: by 2002:a05:693c:8113:b0:385:7045:1736 with SMTP id
 5a478bee46e88-389f491e53dmr1701597eec.19.1797090615916; 
 Sat, 12 Dec 2026 07:50:15 -0800 (PST)
X-Received: by 2002:a05:693c:8113:b0:385:7045:1736 with SMTP id
 5a478bee46e88-389f491e53dmr1701575eec.19.1797090615266; 
 Sat, 12 Dec 2026 07:50:15 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:14 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 04/11] target/hexagon: fix the exponent of a negative power of
 two in QFloat
Date: Sat, 12 Dec 2026 07:49:59 -0800
Message-Id: <20261212155006.1321281-5-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: aqzPCMpsUNCmi3AKSa4Ee1oTKNCjxqoK
X-Proofpoint-ORIG-GUID: aqzPCMpsUNCmi3AKSa4Ee1oTKNCjxqoK
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d6d38 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8k2ZICZGwUKgVKwe:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=D6IDOw9tQkYocPDXym4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXzv/xy4uXbeg9
 DBaRnvT9tMh+fpV58XtgW5vfbPC5n7XaewmvlEGxhw5YAOgWACT+EnumTCAgIwMabXdfyMYiTpZ
 Y9s3wsypnEU3makJU28v+WKIElEqgNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX3xkE5R81AznV
 9+ITDZ5VznF28vHH2A6NGAccs1DlNs/eA+ZqxSNhxshELQQtZn0LG/C6zFQ7SWRzya4bwMFGhr6
 0n+XT1fUDPrFkFiJkZl21R8Byo1kNIUcz14fCUA0keR6cKinYHNoGqY2FhdS/+9XU7uffrC9L1O
 F1LWKxJELPTetqZVJizUtW6b0M5WyBzWKyV3fYHLz3XKot+3ugjI0Y9YORzu0szhttZwoPkS8tj
 tFUIEwHCevmeKzuiLKph+qurXdsg0Xbb+jyjZeosVDQLWXHWvzvzaBLoBuIL7OCSyIFTjflvEuZ
 KF2CLwpVIlVnREoXypjGywVd/t3lsutpgMQDA9qZg+FhhUnB8lOadqp5Cso0gKx85+wO/ho+WoH
 XLc1Cn4I/Kjt8F4Qj/laiATYxvbp5IlKbRCHaMXl2aSNK2/uLCiAOu2GvEXge408eKR4YzgWpRv
 +LX3HDoHLE5QP1dScWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBzaWduaWZpY2FuZCBvZiAtMiBpcyByZXByZXNlbnRhYmxlLCBzbyBrZWVwIHRoZSBleHBvbmVu
dCBmb3IgaXQsIGFuZApjb3VudCBpdCBhcyBoYXZpbmcgdGhlIGV4cG9uZW50IGJlbG93IHdoZW4g
Y2hvb3NpbmcgdGhhdCBvZiBhIHN1bS4KT3RoZXJ3aXNlIHggKyAwIGdvdCBvbmUgdG9vIG1hbnkg
Zm9yIGEgbmVnYXRpdmUgcG93ZXIgb2YgdHdvLgoKRml4ZXM6IDI2MzNkYTFlMTI3ZiAoInRhcmdl
dC9oZXhhZ29uOiBhZGQgdGhlIFFGbG9hdCBsb2dpYyIpCkNjOiBxZW11LXN0YWJsZUBub25nbnUu
b3JnClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNv
bT4KLS0tCiB0YXJnZXQvaGV4YWdvbi9tbXZlYy9tYWNyb3MuaCAgICAgICB8ICA0ICstLQogdGFy
Z2V0L2hleGFnb24vbW12ZWMvbW12ZWNfcWZsb2F0LmggfCAgMSArCiB0YXJnZXQvaGV4YWdvbi9t
bXZlYy9odnhfcWZsb2F0LmMgICB8IDIyICsrKysrKysrKysrKysrKy0KIHRlc3RzL3RjZy9oZXhh
Z29uL3FmbG9hdF92ODEuYyAgICAgIHwgNDEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysK
IDQgZmlsZXMgY2hhbmdlZCwgNjUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9tYWNyb3MuaCBiL3RhcmdldC9oZXhhZ29uL21t
dmVjL21hY3Jvcy5oCmluZGV4IDE0MWZkNmJjMDAzLi5kZjViYjhlYmJkZiAxMDA2NDQKLS0tIGEv
dGFyZ2V0L2hleGFnb24vbW12ZWMvbWFjcm9zLmgKKysrIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMv
bWFjcm9zLmgKQEAgLTQ3NiwxMCArNDc2LDEwIEBACiAgICAgICAgICAgICBpbnQgcmV4cDsgXAog
ICAgICAgICAgICAgaWYgKChBKS5leHAgPiAoQikuZXhwKSB7IFwKICAgICAgICAgICAgICAgICBy
ZXhwID0gcGEuY2xzID09IGZsb2F0X2NsYXNzX3plcm8gPyAoQikuZXhwIDogXAotICAgICAgICAg
ICAgICAgICAgICAgICBNQVgocGEuZXhwIC0gc3ViLCAoQikuZXhwKTsgXAorICAgICAgICAgICAg
ICAgICAgICAgICBNQVgocWZsb2F0X2xlYWRpbmdfZXhwKEEsIHBhKSAtIHN1YiwgKEIpLmV4cCk7
IFwKICAgICAgICAgICAgIH0gZWxzZSB7IFwKICAgICAgICAgICAgICAgICByZXhwID0gcGIuY2xz
ID09IGZsb2F0X2NsYXNzX3plcm8gPyAoQSkuZXhwIDogXAotICAgICAgICAgICAgICAgICAgICAg
ICBNQVgocGIuZXhwIC0gc3ViLCAoQSkuZXhwKTsgXAorICAgICAgICAgICAgICAgICAgICAgICBN
QVgocWZsb2F0X2xlYWRpbmdfZXhwKEIsIHBiKSAtIHN1YiwgKEEpLmV4cCk7IFwKICAgICAgICAg
ICAgIH0gXAogICAgICAgICAgICAgRmxvYXRQYXJ0czY0IHByID0gcGFydHM2NF9hZGRzdWIoJnBh
LCAmcGIsIFwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAm
c3RhdHVzLCBmYWxzZSk7IFwKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL21tdmVjL21tdmVj
X3FmbG9hdC5oIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMvbW12ZWNfcWZsb2F0LmgKaW5kZXggZDJh
NDI5NjFkNzIuLmM5ZThhZjczZGFhIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9t
bXZlY19xZmxvYXQuaAorKysgYi90YXJnZXQvaGV4YWdvbi9tbXZlYy9tbXZlY19xZmxvYXQuaApA
QCAtMTIwLDYgKzEyMCw3IEBAIHVpbnQ2NF90IHFmbG9hdF9yb3VuZF9leHRfcGFydHModW5zaWdu
ZWQgc2l6ZSwgRmxvYXRQYXJ0czY0IHBhcnRzLCBpbnQgZXhwLAogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBib29sIGRlZmVycmVkX3NpZ24sCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHFmcm5kX21vZGVfZW51bV90IHFmcm5kX21vZGUpOwogRmxvYXRQYXJ0czY0IHFm
bG9hdF91bmZsb2F0X3BhcnRzKHVuZmxvYXQgdSk7CitpbnQgcWZsb2F0X2xlYWRpbmdfZXhwKHVu
ZmxvYXQgdSwgRmxvYXRQYXJ0czY0IHBhcnRzKTsKIAogdWludDY0X3QgaGFuZGxlX2luZmluaXR5
X25hbl9hZGQodW5mbG9hdCB1LCB1bmZsb2F0IHYsIHVpbnQ2NF90IHBvc19uYW5fdmFsLAogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdWludDY0X3QgbmVnX25hbl92YWwsIHVpbnQ2
NF90IHBvc19pbmZfdmFsLApkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3Fm
bG9hdC5jIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCmluZGV4IGY2ZTMzN2Vk
MmE3Li5iY2Y2ZWJjY2Y0YSAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3Fm
bG9hdC5jCisrKyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYwpAQCAtMTUwLDYg
KzE1MCwyMCBAQCBGbG9hdFBhcnRzNjQgcWZsb2F0X3VuZmxvYXRfcGFydHModW5mbG9hdCB1KQog
ICAgIHJldHVybiBwYXJ0czsKIH0KIAorLyoKKyAqIFRoZSBleHBvbmVudCBvZiB0aGUgbGVhZGlu
ZyBiaXQgb2YgYSBub256ZXJvIHFmbG9hdCwgZm9yIGNob29zaW5nIHRoZQorICogZXhwb25lbnQg
b2YgYSBzdW0uICBBIHBvd2VyIG9mIHR3byB0aGF0IGlzIG5lZ2F0aXZlIGFzIHRoZSBzaWduaWZp
Y2FuZAorICogc3RhbmRzLCBhcyBvcHBvc2VkIHRvIGJ5IGEgZGVmZXJyZWQgbmVnYXRpb24sIGlz
IHJlcHJlc2VudGFibGUgYnkgdGhlCisgKiBleHBvbmVudCBiZWxvdywgYXMgLTJebiBjb3VudHMg
YXMgaGF2aW5nIHRoZSBleHBvbmVudCBuIC0gMS4KKyAqLworaW50IHFmbG9hdF9sZWFkaW5nX2V4
cCh1bmZsb2F0IHUsIEZsb2F0UGFydHM2NCBwYXJ0cykKK3sKKyAgICBib29sIHBvd2VyX29mX3R3
byA9IHBhcnRzLmZyYWMgPT0gVUlOVDY0X0MoMSkgPDwgNjM7CisgICAgYm9vbCBuZWdhdGl2ZV9z
aWcgPSBwYXJ0cy5zaWduIF4gdS5zaWduOworCisgICAgcmV0dXJuIHBhcnRzLmV4cCAtIChwb3dl
cl9vZl90d28gJiYgbmVnYXRpdmVfc2lnKTsKK30KKwogc3RhdGljIHZvaWQgcWZsb2F0X2FwcGx5
X2luZXhhY3QoRmxvYXRQYXJ0czY0ICpwYXJ0cywgdWludDhfdCBleHQpCiB7CiAgICAgTFJFUV90
IGxyZXEgPSBleHQgJiBFWFQzMl9CSVRNQVNLOwpAQCAtMjUyLDggKzI2NiwxNCBAQCB1aW50NjRf
dCBxZmxvYXRfcm91bmRfZXh0X3BhcnRzKHVuc2lnbmVkIHNpemUsIEZsb2F0UGFydHM2NCBwYXJ0
cywgaW50IGV4cCwKICAgICAgICAgfQogICAgICAgICByZXR1cm4gcWZsb2F0X3BhY2tfZXh0KHNp
emUsIHNpZywgTUFYKGV4cCwgZW1pbikgKyBiaWFzLCBscmVxKTsKICAgICB9CisgICAgLyoKKyAg
ICAgKiBBIHNpZ25pZmljYW5kIG9mIC0yIGV4YWN0bHkgaXMgcmVwcmVzZW50YWJsZSwgc28gbm8g
bmVlZCB0byBtb3ZlIHRvCisgICAgICogdGhlIG5leHQgZXhwb25lbnQgZm9yIGl0LgorICAgICAq
LwogICAgIG5lZ19zaWcgPSBwYXJ0cy5zaWduICE9IGRlZmVycmVkX3NpZ247Ci0gICAgaWYgKHBh
cnRzLmV4cCAtIGV4cCA+PSAxKSB7CisgICAgaWYgKHBhcnRzLmV4cCAtIGV4cCA+PSAxICYmCisg
ICAgICAgICEobmVnX3NpZyAmJiBwYXJ0cy5leHAgLSBleHAgPT0gMSAmJgorICAgICAgICAgIHBh
cnRzLmZyYWMgPT0gVUlOVDY0X0MoMSkgPDwgNjMpKSB7CiAgICAgICAgIGV4cCsrOwogICAgIH0K
ICAgICBpZiAoZXhwID4gZW1heCB8fApkaWZmIC0tZ2l0IGEvdGVzdHMvdGNnL2hleGFnb24vcWZs
b2F0X3Y4MS5jIGIvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jCmluZGV4IDM5MDc5MjVj
YTFkLi43N2VlMWQ3Y2I4ZSAxMDA2NDQKLS0tIGEvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4
MS5jCisrKyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwpAQCAtOTUsNiArOTUsNDQg
QEAgc3RhdGljIHZvaWQgdGVzdF9xZjMyKHZvaWQpCiAgICAgY2hlY2tfb3V0cHV0X3coX19MSU5F
X18sIDMpOwogfQogCisvKgorICogQSBuZWdhdGl2ZSBwb3dlciBvZiB0d28gaXMgcmVwcmVzZW50
YWJsZSB3aXRoIHRoZSBleHBvbmVudCBiZWxvdywgc28gaXQgaXMKKyAqIHRoZSBleHBvbmVudCBv
ZiBhIHN1bSB3aXRoIGEgemVybywgYXMgaW4gdGhlIG5lZ2F0aW9uIG9mIGEgdmFsdWUgdGhhdCBy
b3VuZHMKKyAqIHVwIHRvIGEgcG93ZXIgb2YgdHdvLiAgRWFjaCByZXN1bHQgaXMgY2hlY2tlZCBh
cyBpdCBpcyBzdG9yZWQuCisgKi8KK3N0YXRpYyB2b2lkIHRlc3RfcWZfbmVnYXRpdmVfcG93ZXJf
b2ZfdHdvKHZvaWQpCit7CisgICAgYXNtIHZvbGF0aWxlKAorICAgICAgICAicjAgPSAjMHgzYzAx
M2MwMVxuIgorICAgICAgICAidjEgPSB2c3BsYXQocjApXG4iCisgICAgICAgICJyMCA9ICMweDAz
ZmYwM2ZmXG4iCisgICAgICAgICJ2MiA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInYwLnFmMTYg
PSB2bXB5KHYyLmhmLCB2MS5oZilcbiIKKyAgICAgICAgInYzLnFmMTYgPSB2bmVnKHYwLnFmMTYp
XG4iCisgICAgICAgICJyMCA9ICMweDgwMDAwMDAwXG4iCisgICAgICAgICJ2MSA9IHZzcGxhdChy
MClcbiIKKyAgICAgICAgInIwID0gIzB4M2Y4MDAwMDFcbiIKKyAgICAgICAgInYyID0gdnNwbGF0
KHIwKVxuIgorICAgICAgICAidjQucWYzMiA9IHZtcHkodjEuc2YsIHYyLnNmKVxuIgorICAgICAg
ICAicjAgPSAjMHgwMDAwMDAwMVxuIgorICAgICAgICAidjEgPSB2c3BsYXQocjApXG4iCisgICAg
ICAgICJyMCA9ICMweDNmN2ZmZmZmXG4iCisgICAgICAgICJ2MiA9IHZzcGxhdChyMClcbiIKKyAg
ICAgICAgInY1LnFmMzIgPSB2bXB5KHYxLnNmLCB2Mi5zZilcbiIKKyAgICAgICAgInY2LnFmMzIg
PSB2c3ViKHY0LnFmMzIsIHY1LnFmMzIpXG4iCisgICAgICAgICJ2bWVtdSglW291dDBdKSA9IHYz
XG4iCisgICAgICAgICJ2bWVtdSglW291dDFdKSA9IHY2XG4iCisgICAgICAgIDoKKyAgICAgICAg
OiBbb3V0MF0gInIiKCZvdXRwdXRbMF0pLCBbb3V0MV0gInIiKCZvdXRwdXRbMV0pCisgICAgICAg
IDogInIwIiwgInYwIiwgInYxIiwgInYyIiwgInYzIiwgInY0IiwgInY1IiwgInY2IiwgIm1lbW9y
eSIpOworCisgICAgZXhwZWN0X2goMCwgMHg4MDAwKTsKKyAgICBjaGVja19vdXRwdXRfaChfX0xJ
TkVfXywgMSk7CisgICAgb3V0cHV0WzBdID0gb3V0cHV0WzFdOworICAgIGV4cGVjdF93KDAsIDB4
ODAwMDAwZTkpOworICAgIGNoZWNrX291dHB1dF93KF9fTElORV9fLCAxKTsKK30KKwogc3RhdGlj
IHZvaWQgdGVzdF9xZjMyX2JmX2NvbnZlcnNpb24odm9pZCkKIHsKICAgICBIVlhfVmVjdG9yIG9u
ZSA9IFE2X1ZfdnNwbGF0X1IoMHgzYzAwM2MwMCk7CkBAIC0zMDksNiArMzQ3LDcgQEAgc3RhdGlj
IHZvaWQgdGVzdF9xZl9lbmNvZGluZyh2b2lkKQogICAgICAgICBpbnQgb3A7CiAgICAgICAgIHVp
bnQxNl90IGEsIGIsIHFmOwogICAgIH0gaGZfY2FzZXNbXSA9IHsKKyAgICAgICAgeyBRT1BfQURE
LCAweGJjMDAsIDB4MDAwMCwgMHg4MDBlIH0sCiAgICAgICAgIHsgUU9QX0FERCwgMHg4NDAwLCAw
eDAwMDAsIDB4YzAwMSB9LAogICAgICAgICB7IFFPUF9BREQsIDB4YzAwMCwgMHgxNTlhLCAweDgw
MGYgfSwKICAgICAgICAgeyBRT1BfQURELCAweDAwMDEsIDB4MDAwMCwgMHgwMDAxIH0sCkBAIC0z
MjgsNiArMzY3LDcgQEAgc3RhdGljIHZvaWQgdGVzdF9xZl9lbmNvZGluZyh2b2lkKQogICAgICAg
ICBpbnQgb3A7CiAgICAgICAgIHVpbnQzMl90IGEsIGIsIHFmOwogICAgIH0gc2ZfY2FzZXNbXSA9
IHsKKyAgICAgICAgeyBRT1BfQURELCAweGJmODAwMDAwLCAweDAwMDAwMDAwLCAweDgwMDAwMDdl
IH0sCiAgICAgICAgIHsgUU9QX0FERCwgMHg4MDAwMDAwMSwgMHgwMDAwMDAwMCwgMHhmZmZmZmYw
MSB9LAogICAgICAgICB7IFFPUF9BREQsIDB4YmY4MDAwMDAsIDB4M2Y4MDAwMDEsIDB4MDAwMDAw
N2YgfSwKICAgICAgICAgeyBRT1BfU1VCLCAweGJmODAwMDAwLCAweGJmODAwMDAwLCAweDAwMDAw
MDdmIH0sCkBAIC0zODEsNiArNDIxLDcgQEAgaW50IG1haW4oKQogewogICAgIHRlc3RfcWYxNigp
OwogICAgIHRlc3RfcWYzMigpOworICAgIHRlc3RfcWZfbmVnYXRpdmVfcG93ZXJfb2ZfdHdvKCk7
CiAgICAgdGVzdF9xZjMyX2JmX2NvbnZlcnNpb24oKTsKICAgICB0ZXN0X3FmX3plcm9fbmVnYXRp
dmUoKTsKICAgICB0ZXN0X3FmX2VuY29kaW5nKCk7Ci0tIAoyLjM0LjEKCg==

