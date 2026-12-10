Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7AF606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9UdW9BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fz8KRlTf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgV3-0003fs-Ss; Thu, 10 Dec 2026 10:56:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xbgV2-0003fk-Ui
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 10:56:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xbgV0-0008Kf-Oe
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 10:56:04 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEWZ3t3227372
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:55:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=4SIf0a0VCKNHNl8nFhW8ZM
 G24UG5Jf/Mj77TSd2TUXk=; b=e9UdW9BVTMIVOoCPuTyUVZwceAW8soeRJ9By9t
 i5q+k14SbufEngdu/RNQbswnC/BmPRNvvaAx8264s/w3OMlUjMfGr8YA76GH0G9S
 86g0xmiIslUKFUeDsAu3rQs2IxcFVUlX8xDYhybFVRqtdLJVzzjRpnQ/+H86zVgW
 gqhmMzsYTa8vFlHK8SIqTnJu27r3JG2IJmVDg3i0r2XlV/wnQMXNpm0gTTmGH3mI
 HT7pOH5XU/nXF6H6DXySAjYbbY0ikIncZkQ63yXxXo7Mo1HXuXR00+RO2w0KSf4H
 eE8vwxhi/C/GBhSPhTqdawiEJT5vanmNbXnqgquhxgtSL+BA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8ctp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:55:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2802120eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 07:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796918155; x=1797522955; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4SIf0a0VCKNHNl8nFhW8ZMG24UG5Jf/Mj77TSd2TUXk=;
 b=Fz8KRlTfH1nHYMqG7el8mY1Z3H60PcN49lDT4iE1PeA5W8jXiBR79kL/0wLwa0gWLm
 OK3tIzOlU/zMG64ugpVO2PN2DkEsj/7v6rZjbarDjQ5jrTe8RWIomXgDpHsYwDtoodgW
 eMwY0JcpYlfsZyzSjy58mpT0byq1fsdpFQSPywDYiBJi5kfKUGoyPCtBPQs1mJ/JjTAe
 rSvVJwzezp0u+eM6yZf6uaGYFJdVZK4BO3v9KVmVoSIotUJkshwcgMjkCa7zmPCLFs0Q
 MzifbEPTBtIGOBvgwNXwGTKPK+wEkkSw8E5OVOi9HpNFL0GCaLJWO12RwqJ0nt8VsjmD
 b/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796918155; x=1797522955;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4SIf0a0VCKNHNl8nFhW8ZMG24UG5Jf/Mj77TSd2TUXk=;
 b=mpHQAntynEfeU1E3V8zh6Zq3yGQ39QKaXX/HjBqeFTgqHVsLYGYLMFKYqgFDi01sd8
 wtDWJaTOmE7YTZ4Gww9qaFHkjFaf2zDj6vIZOo4DYbZCM+0KkQ+jS1hdUwjl7wJL9Tvk
 VaGw8potvhNGYW/dcjZqnZqO0DXC019sQyiLIKpRLfxx8c1L+GsjqC7/4B36ChgJddIL
 EKD458jEMij7r65tvZJl7Vs5oXuEsFw0wno6VcRwG0gSmasDX+XWixdFGFwCHY4ibhf+
 aQ390qVTyz0dQ7AFfFg7vRgHmi1oS2WLlagRHQQPORBM1sXw2wMcBe2qIGPNigDMCYSK
 DJzw==
X-Gm-Message-State: AB4q+uH871pUzQ7SWCcF5dWPVc/oSeHr+pD0Jc9zjWMIu7w4rovMWdg8
 PuSr3LHrdPec9Ynjl8dCe83MDGwxYAelOhAn5gizyYWjZjz87n2lnFLd/xp07QkBRXyMowd78eP
 xsfgqVX571mfmZtJCsEo1BXQjYUGoLWvyfsgrwkT9tewWXlfgoF8SP/GyPAua7x5yQw==
X-Gm-Gg: AZFdTZeUClvIR8aX9I1jTPxX1kTxHPffpaSeYHYNyFJIgRFKuqBARlgiWsi69mF7Qax
 MhlH6M6+mdMpcR6gMPYEQFNtGc29u5OdzZhMw50iiMF4uXsQdyFEU26QeEf9KJLRPYY8/0ojNxh
 YOZEymgm6xNCmekythN2bd0LiIgr6/7gOwjOil3HQJO2iXklWhYxXemqNvHLcPPvA+BC68bzQfI
 Jm3DP4QBFGsqOA8O/h+gW7SPx7kHbnTP8YFejASve27zAFjj+sMigKWtbcV6x0Ky7bP70TRCl51
 67W6eMfolIg2STe6cSovIdvfhf8UKhlHT6nyapnqhAecjNF7LfA8z4bo+TDDGPapyl/RhhAioRJ
 uAxnWTL+6OWbv8mWPt23AhftLdufuxkra/YJfjccWLRu2pYznFJRNQxXF5BuipHG9Vz7CQntNLo
 OSkvy/FiQ3NXixBfA5RqwfTw==
X-Received: by 2002:a05:7301:5808:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-389cc60a835mr4378044eec.3.1796918154926; 
 Thu, 10 Dec 2026 07:55:54 -0800 (PST)
X-Received: by 2002:a05:7301:5808:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-389cc60a835mr4378004eec.3.1796918154316; 
 Thu, 10 Dec 2026 07:55:54 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befdf9b1sm26331580eec.27.2026.12.10.07.55.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:55:53 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Michael Lund <mlund@qti.qualcomm.com>
Subject: [PATCH for 11.2] target/hexagon: make SSR.CFI writable from v83
Date: Thu, 10 Dec 2026 07:55:52 -0800
Message-Id: <20261210155552.4145528-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX6+aTs/LYqPbx
 g3JVO0eBN02XkJDR8ZKj5qlWw+6MQPtYBoUC752rY8VJDe/we/7IfDM7vx+ixDp51YfHr02D56t
 K+EFIhdVCBejLLChvOXNk1DjqUDterO1twN1uwmawiv9LmFh6gib1cGsUwUkjoKoRe52bfAp6UU
 Ssakwj1P4g84mZlLvev4zhobyeL7pK+IXXZ225STwh+ZvNqye70qHBv5z45rSqbga+PMoXI+ksU
 gEh49QHUw8Aix9WJHmimLU5l8A9uzPVDCht8EdpX2LWnTAtkEgZV1TcxHaSMnas9Bz6HpldPQqq
 eESy1vg/qGw/ndfLR4koSDtuhrCojVYTXGofzD3CgK1TTD320BXGlKi9/ws0ywHxsXYB2TBQqdo
 d1fdyrV7tu3GpMOTHs7xfQ3IDqmR7nQnUNkzlsRv5m6vW3+niom0pIQXm0+Zk3Ys/3WpCPkFkcY
 N8g1zSI1SDEVWjnoPmQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1acb8d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=lJYXmvEfkUnNybqJCKEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: ZUKTk3as5WX0JGqEwzfzPi31d7mDvZPU
X-Proofpoint-GUID: ZUKTk3as5WX0JGqEwzfzPi31d7mDvZPU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXxKKnwVajV7bT
 NRwzmY5hxTAdg0thVtik87uugKZgF7JW/pYR/hX7OibyZnVHpgeMk+tlkHLhbGF0umDS4Xfl72A
 2Jn7kcWh1xdCsIUEU95XdS7//k5s9n4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U1NSLkNGSSBpcyBhIHJlYWQvd3JpdGUgYml0IHN0YXJ0aW5nIHdpdGggdjgzLCBidXQgdGhlIFNT
UiB3cml0ZSBtYXNrIHdhcwpzZXQgdG8gaW1tdXRhYmxlLgoKV2hlbiBhIGd1ZXN0IE9TIHJlc3Rv
cmVkIHRoZSBTU1Igb2YgYW4gaW5jb21pbmcgdGhyZWFkIHdpdGggQ0ZJIGJpdCBjbGVhcmVkLAp0
aGUgd3JpdGUgd2FzIGRyb3BwZWQgYW5kIHRoZSBzdGFsZSBDRkk9MSBvZiB0aGUgaW50ZXJydXB0
ZWQgdGhyZWFkIHdhcyBrZXB0LgpBIGxhdGVyIHJ0ZSB0aGVuIHJlc3RvcmVkIHRoYXQgc3RhdGUg
YW5kIHJhaXNlZCBhIHNwdXJpb3VzIENGSSBleGNlcHRpb24uCgpBbGxvdyBndWVzdCB3cml0ZXMg
dG8gU1NSLkNGSSBmb3IgdjgzIGFuZCBsYXRlci4gIEFsc28gbWFrZSBydGUgdGFrZQp0aGUgQ0ZJ
IHN0YXRlIGZyb20gdGhlIFNTUiB2YWx1ZSB3cml0dGVuIGJ5IHRoZSBzYW1lIHBhY2tldC4KCkZp
eGVzOiBlMzU4NjdiOWNhNTcgKCJ0YXJnZXQvaGV4YWdvbjogaW1wbGVtZW50IGNvbnRyb2wgZmxv
dyBpbnRlZ3JpdHkgKENGSSkiKQpTdWdnZXN0ZWQtYnk6IE1pY2hhZWwgTHVuZCA8bWx1bmRAcXRp
LnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3Mu
cXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lzLmggfCA3ICsrKysr
LS0KIHRhcmdldC9oZXhhZ29uL2dlbnB0ci5jICAgICAgfCAzICsrKwogMiBmaWxlcyBjaGFuZ2Vk
LCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hl
eGFnb24vZ2VuX3RjZ19zeXMuaCBiL3RhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lzLmgKaW5kZXgg
YTNmMDdiZDQ3YjkuLjc3YThhMzU5ZTE1IDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9nZW5f
dGNnX3N5cy5oCisrKyBiL3RhcmdldC9oZXhhZ29uL2dlbl90Y2dfc3lzLmgKQEAgLTEzNiwxMCAr
MTM2LDEzIEBACiAgICAgZG8geyBcCiAgICAgICAgIFRDR3ZfaTMyIGNmaSA9IHRjZ190ZW1wX25l
d19pMzIoKTsgXAogICAgICAgICBUQ0d2X2kzMiBuZXdfc3NyID0gdGNnX3RlbXBfbmV3X2kzMigp
OyBcCi0gICAgICAgIHRjZ19nZW5fZXh0cmFjdF9pMzIoY2ZpLCBoZXhfdF9zcmVnW0hFWF9TUkVH
X1NTUl0sIFwKKyAgICAgICAgLyogQSB3cml0ZSB0byBTU1IgaW4gdGhlIHJ0ZSBwYWNrZXQgZGV0
ZXJtaW5lcyB0aGUgcmVzdG9yZWQgQ0ZJICovIFwKKyAgICAgICAgVENHdl9pMzIgY3VyX3NzciA9
IGN0eC0+dF9zcmVnX25ld192YWx1ZVtIRVhfU1JFR19TU1JdID8gXAorICAgICAgICAgICAgY3R4
LT50X3NyZWdfbmV3X3ZhbHVlW0hFWF9TUkVHX1NTUl0gOiBoZXhfdF9zcmVnW0hFWF9TUkVHX1NT
Ul07IFwKKyAgICAgICAgdGNnX2dlbl9leHRyYWN0X2kzMihjZmksIGN1cl9zc3IsIFwKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICByZWdfZmllbGRfaW5mb1tTU1JfQ0ZJXS5vZmZzZXQsIDEp
OyBcCiAgICAgICAgIGZTRVRfQ0ZJKGNmaSk7IFwKLSAgICAgICAgdGNnX2dlbl9kZXBvc2l0X3Rs
KG5ld19zc3IsIGhleF90X3NyZWdbSEVYX1NSRUdfU1NSXSwgXAorICAgICAgICB0Y2dfZ2VuX2Rl
cG9zaXRfdGwobmV3X3NzciwgY3VyX3NzciwgXAogICAgICAgICAgICAgICAgICAgICAgICAgICAg
dGNnX2NvbnN0YW50X3RsKDApLCBcCiAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWdfZmll
bGRfaW5mb1tTU1JfRVhdLm9mZnNldCwgXAogICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVn
X2ZpZWxkX2luZm9bU1NSX0VYXS53aWR0aCk7IFwKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29u
L2dlbnB0ci5jIGIvdGFyZ2V0L2hleGFnb24vZ2VucHRyLmMKaW5kZXggOTBiNzFlYmMwMTYuLmI1
N2U5NzBkM2UzIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9nZW5wdHIuYworKysgYi90YXJn
ZXQvaGV4YWdvbi9nZW5wdHIuYwpAQCAtMjk5LDYgKzI5OSw5IEBAIHN0YXRpYyB2b2lkIGdlbl9s
b2dfc3JlZ193cml0ZShEaXNhc0NvbnRleHQgKmN0eCwgaW50IHJudW0sIFRDR3ZfaTMyIHZhbCkK
IHsKICAgICB1aW50MzJfdCByZWdfbWFzayA9IHNyZWdfaW1tdXRfbWFza3Nbcm51bV07CiAKKyAg
ICBpZiAocm51bSA9PSBIRVhfU1JFR19TU1IgJiYgY3R4LT5oZXhfZGVmLT5oZXhfdmVyc2lvbiA+
PSBIRVhfVkVSX1Y4MykgeworICAgICAgICByZWdfbWFzayAmPSB+KDF1IDw8IHJlZ19maWVsZF9p
bmZvW1NTUl9DRkldLm9mZnNldCk7CisgICAgfQogICAgIGlmIChybnVtID09IEhFWF9TUkVHX01P
REVDVEwgfHwgcm51bSA9PSBIRVhfU1JFR19TWVNDRkcpIHsKICAgICAgICAgdHJhbnNsYXRvcl9p
b19zdGFydCgmY3R4LT5iYXNlKTsKICAgICB9Ci0tIAoyLjM0LjEKCg==

