Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED852606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHB57lPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDHLODjd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhM-0005pH-ER; Tue, 01 Dec 2026 16:47:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh9-0005lt-4l
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh7-000654-BY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:26 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1Jfcnf2352010
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mUIfwjd22mOGb7evCGt4E58d3OvqFXKg6pT4y7S2ckc=; b=dHB57lPZ0wLaUXCN
 YoyfdFpeJivzHB8gXe8zdvSIMnM4ZHnFjjTD7EXbxtMuPvX07gRzGEy+pg/4Kr8L
 Y7pTiCYNuImrrYT+yibrBzQH2cTqed0i2fhv7NYChRrtvJT9F289sxGnUjfg5rwm
 OIMRhZkK6QUQi2lc2QPD+HxnFDNNkrVjhduoE5kFy7keJXpViShYSnIb7AieMmeO
 AxJtmQD/zOJSI+UPLw5utIXSkshFHqN9QFJ7jotjYJtS6CkNjlmKm2GU7NT289m8
 ETAC2oEkGDLSb8OiT5ZiLhb5MOR1UeNybwOjoapC4LGCKdBVI9BmEoi7S760oDQ0
 VStRNw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9gckp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:24 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1383723dfddso228632c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161643; x=1796766443; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mUIfwjd22mOGb7evCGt4E58d3OvqFXKg6pT4y7S2ckc=;
 b=DDHLODjd6lXwfsQl4WwMOO1tT2bf6+mEwCTFYEHYM7/zR5w8NjkEnNMIdqnfn9jGRt
 B+ySJ82dr6+YbvTQaD0PMhxzvdUSFm0I+jP/MiHr+58pgm92vrcV4TC91k/M0Be+hGWh
 2T2tZe/yybyf9IoWAKglG2WW0Kxe5fnPWGrEauYuw6zeoWHlvSSt8tjlBCZYmKXf8bVQ
 3TVC53pRehshVQoRXVIBbV4ogG2/ENgExKsHn6tRG9OcQmNj5dg6l5STYtZkDd6dixZb
 qKZKhATxf0sokCGUqmrtzaWA3F82+E2WOLlnvECZo4Hxltgvr/eAPF5iJxJ5KCxYPyNO
 G26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161643; x=1796766443;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mUIfwjd22mOGb7evCGt4E58d3OvqFXKg6pT4y7S2ckc=;
 b=j69UfjIOmc3omBbyVS4HJB2SNw0aaj+Nr3YtVyf5oULIOAcsZAFHN0MCWrSJhIvUkF
 yKmE+9JyyCa6NwPAmuqWOepjKNWq8z+MVB5fwaakz1JH/Oa9teia0g6VdF8Mf35vsaqM
 /hbw4+IVlVukYnxuG1xjsPxCSp79n0ZRe3+qR8OKtZd4FYShlVkfNNC9uEi2523GpiJc
 uoA6/Kmrqmf5ygfKeu9iP11L6hzCqUczDoG8dyduKqB16EPp/NsT+10j8j7fYXAL8SG8
 ArSUuEpmNFIh8uIU+FarN8UwG5BXh1pVvIt4wGgXJdsA9VfnHwBUooADnqTE95H6cwVw
 9xVQ==
X-Gm-Message-State: APuU4Z+t7elOSU/zaX2T/aLWveTK1Q+oDEGWuRk8bLbFBcYrkg/O8w+5
 w6y0qoT8EtmSEpy44X9laYghcVm32zd6gVx7H0sS/5gy2F70zq3IbcfE84w4IpsbRfjrxX61pEk
 UMKlJ2bQfi2pYVh0Coqtch2VnlQPA9sL6qj5mb/erCNGBCp45QY1wb52ohiortwltDw==
X-Gm-Gg: AZFdTZcaPKS26OECJf5lZBejWIc35mF5ZKDvmv1q1bC9Q9Bp/CHh2YsGJoItuxNWFOk
 eeIYtSTLtBLaEl5HCmjxiSCfJTRPvgwTxdOoU9725BAF1CJQuz7Yr2X7rnkEIum9Ufu9WiaXKvt
 I148OH5SYyqfZD/xWTJvVZBYKBwpJUxFJil+Ig5k+xgLP5G7GeWaBsjXnOnrGMS4dTCZOeometa
 i5/VwCgwg12cCsn2fzeLAKYDXk1GPAQhUBWD2fFq82BmfSGs+9P6WSdFpPWDxALQ/dd2Tm6ZX79
 OzDOqGHtf09aZeksFVRVFEBBmKp3Zhx+E57GlQQwgoi/Z51/E4LUbIXu3VKkzT1b8WQvmFoCvAW
 IEpE/zU+g/70J8GfoOybkP5/UoJFcIIaoyFbXWNzt861RfJYTGJLdaSdc3svwyu1QrxhbnQ2wgA
 mZohYc21yNAXVQw3hyyQou
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5568a16c2mr31553415c88.11.1796161643202; 
 Tue, 01 Dec 2026 13:47:23 -0800 (PST)
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5568a16c2mr31553389c88.11.1796161642695; 
 Tue, 01 Dec 2026 13:47:22 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:22 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 4/6] target/hexagon: don't spin on a pending
 interrupt while in EX state
Date: Tue,  1 Dec 2026 13:47:13 -0800
Message-Id: <20261201214715.3042464-5-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: RWnJRqnTcQ6udSPm1HDEluCDMYSKLXyN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX7DegZnsTA7bF
 lNjqHbeTJmDa/GY0x8RdN0vNwhxbIV9PA6UH6xT6R4+t1kSenUCmf4L47uPc+YtLGEFdXdMdss0
 eOdwt23yOHM6V7yAVGHtdiksBytnATA=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f406c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RiiiiAU2fe473hKEmJoA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: RWnJRqnTcQ6udSPm1HDEluCDMYSKLXyN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfXymunRpEsoqYh
 p/u8iwxLdjL54NJpNpSiDHiA5wgibOCaU2EhKBLwCZJywikPg2vQrAApnwJ0TwTi8Tw8yDpDm1K
 i8V+rFrhw22GYCkL8H8DxcWphjE0p7v6LcHg16WH2DHLVO1ApxdLGKwkZcDWPrD9suyfd/GSM6r
 m5t63DgQpX8+DN0PgTpCqrygcb/DI3u4tguar2Y2975S1RMvhKXFhkozdEOn4H7TxF/cCoO/nZi
 q6g9xesa9FU4s0qs/1c+dQ975KVEeTIiLLm49H9WPWTgPzYDsfB0YPKHOPRq1Lw2lU3idYkiYnd
 LVP95oZjZnyz5ntFIc2hGnHmRFx4DBwA7gkjhZqdYnyOg06LL4seZMIBNZz/luteisgtWoUZX0k
 kPMoQiu43fICXVk5MxHEKz8eP5TRadVETfpFzZLcSlmRBCGcHz3D0zKo6Y9cxZFse3s+0980rzo
 LYnT2SffJsC5JNuNU/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010086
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

V2hlbiBhIHBlbmRpbmcgaW50ZXJydXB0IGNvdWxkIG5vdCBiZSBkZWxpdmVyZWQgYmVjYXVzZSB0
aGUgdGhyZWFkIHdhcwppbiBFWCBzdGF0ZSwgaGV4X2NoZWNrX2ludGVycnVwdHMoKSBsZWZ0IGlu
dGVycnVwdF9yZXF1ZXN0IHNldC4gIFRoZQp0aHJlYWQgdGhlbiB0b29rIHRoZSBCUUwgYW5kIHJl
LXJhbiB0aGUgY2hlY2sgYWZ0ZXIgZXZlcnkgVEIgdW50aWwgRVgKY2xlYXJlZC4gIEEgaHlwZXJ2
aXNvciBzdWNoIGFzIG1pbml2bSBydW5zIGl0cyBtb25pdG9yIGluIEVYIHN0YXRlIHdpdGgKaW50
ZXJydXB0cyBtYXNrZWQsIHNvIHdpdGggc2V2ZXJhbCB0aHJlYWRzIGluc2lkZSB0aGUgbW9uaXRv
ciB0aGUgQlFMCnRyYWZmaWMgc3RhcnZlZCB0aGUgdGhyZWFkIHRoYXQgaGVsZCB0aGUgbW9uaXRv
ciBsb2NrLgoKQ2xlYXIgaW50ZXJydXB0X3JlcXVlc3QgYXMgZm9yIGFueSBvdGhlciB1bmRlbGl2
ZXJhYmxlIGludGVycnVwdC4KTGVhdmluZyBFWCBzdGF0ZSBnb2VzIHRocm91Z2ggaGV4YWdvbl9t
b2RpZnlfc3NyKCksIHdoaWNoIGNhbGxzCmhleF9pbnRlcnJ1cHRfdXBkYXRlKCkgdG8gcmFpc2Ug
aXQgYWdhaW4uCgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFs
Y29tbS5jb20+Ci0tLQogdGFyZ2V0L2hleGFnb24vaGV4X2ludGVycnVwdHMuYyB8IDIzICsrKysr
KysrKysrLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgMTIg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vaGV4X2ludGVycnVwdHMu
YyBiL3RhcmdldC9oZXhhZ29uL2hleF9pbnRlcnJ1cHRzLmMKaW5kZXggNTRhMWVlMGZiNTguLmEw
NzVjYTI1NGFlIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9oZXhfaW50ZXJydXB0cy5jCisr
KyBiL3RhcmdldC9oZXhhZ29uL2hleF9pbnRlcnJ1cHRzLmMKQEAgLTM5MiwxNCArMzkyLDExIEBA
IGJvb2wgaGV4X2NoZWNrX2ludGVycnVwdHMoQ1BVSGV4YWdvblN0YXRlICplbnYpCiB7CiAgICAg
Q1BVU3RhdGUgKmNzID0gZW52X2NwdShlbnYpOwogICAgIGJvb2wgaW50X2hhbmRsZWQgPSBmYWxz
ZTsKLSAgICBib29sIHNzcl9leDsKICAgICBpbnQgbWF4X2ludHMgPSAzMjsKICAgICBib29sIHNj
aGVkY2ZnZW47CiAKICAgICBCUUxfTE9DS19HVUFSRCgpOwogCi0gICAgc3NyX2V4ID0gZ2V0X3Nz
cl9leChlbnYpOwotCiAgICAgLyogRWFybHkgZXhpdCBpZiBub3RoaW5nIHBlbmRpbmcgKi8KICAg
ICBpZiAoZ2V0X2lwZW5kKGVudikgPT0gMCkgewogICAgICAgICByZXN0b3JlX3N0YXRlKGVudiwg
ZmFsc2UpOwpAQCAtNDA5LDcgKzQwNiw3IEBAIGJvb2wgaGV4X2NoZWNrX2ludGVycnVwdHMoQ1BV
SGV4YWdvblN0YXRlICplbnYpCiAgICAgc2NoZWRjZmdlbiA9IGdldF9zY2hlZGNmZ2VuKGVudik7
CiAgICAgZm9yIChpbnQgaSA9IDA7IGkgPCBtYXhfaW50czsgaSsrKSB7CiAgICAgICAgIGlmICgh
Z2V0X2lhZF9iaXQoZW52LCBpKSAmJiBnZXRfaXBlbmRfYml0KGVudiwgaSkpIHsKLSAgICAgICAg
ICAgIGJvb2wgc3lzY2ZnX2dpZSwgaWFkLCBzc3JfaWUsIGltYXNrOworICAgICAgICAgICAgYm9v
bCBzeXNjZmdfZ2llLCBpYWQsIHNzcl9pZSwgc3NyX2V4LCBpbWFzazsKIAogICAgICAgICAgICAg
cWVtdV9sb2dfbWFzayhDUFVfTE9HX0lOVCwKICAgICAgICAgICAgICAgICAgICAgICAgICAgIiVz
OiB0aHJlYWRbIiBUQVJHRVRfRk1UX2xkICJdICIKQEAgLTQyOSw2ICs0MjYsNyBAQCBib29sIGhl
eF9jaGVja19pbnRlcnJ1cHRzKENQVUhleGFnb25TdGF0ZSAqZW52KQogICAgICAgICAgICAgc3lz
Y2ZnX2dpZSA9IGdldF9zeXNjZmdfZ2llKGVudik7CiAgICAgICAgICAgICBpYWQgPSBnZXRfaWFk
X2JpdChlbnYsIGkpOwogICAgICAgICAgICAgc3NyX2llID0gZ2V0X3Nzcl9pZShlbnYpOworICAg
ICAgICAgICAgc3NyX2V4ID0gZ2V0X3Nzcl9leChlbnYpOwogICAgICAgICAgICAgaW1hc2sgPSBn
ZXRfaW1hc2tfYml0KGVudiwgaSk7CiAKICAgICAgICAgICAgIHFlbXVfbG9nX21hc2soQ1BVX0xP
R19JTlQsCkBAIC00NDksMTYgKzQ0NywxNyBAQCBib29sIGhleF9jaGVja19pbnRlcnJ1cHRzKENQ
VUhleGFnb25TdGF0ZSAqZW52KQogICAgIH0KIAogICAgIC8qCi0gICAgICogSWYgd2UgZGlkbid0
IGhhbmRsZSB0aGUgaW50ZXJydXB0IGFuZCBpdCB3YXNuJ3QKLSAgICAgKiBiZWNhdXNlIHdlIHdl
cmUgaW4gRVggc3RhdGUsIHRoZW4gd2Ugd29uJ3QgYmUgYWJsZQotICAgICAqIHRvIGV4ZWN1dGUg
dGhlIGludGVycnVwdCBvbiB0aGlzIENQVSB1bmxlc3Mgc29tZXRoaW5nCi0gICAgICogY2hhbmdl
cyBpbiB0aGUgQ1BVIHN0YXRlLiAgQ2xlYXIgdGhlIGludGVycnVwdF9yZXF1ZXN0IGJpdHMKLSAg
ICAgKiB3aGlsZSBwcmVzZXJ2aW5nIHRoZSBJUEVORCBiaXRzLCBhbmQgd2UgY2FuIHJlLWFzc2Vy
dCB0aGUKLSAgICAgKiBpbnRlcnJ1cHRfcmVxdWVzdCBiaXQocykgd2hlbiB3ZSBleGVjdXRlIG9u
ZSBvZiB0aG9zZSBpbnN0cnVjdGlvbnMuCisgICAgICogSWYgd2UgZGlkbid0IGhhbmRsZSB0aGUg
aW50ZXJydXB0IHRoZW4gd2Ugd29uJ3QgYmUgYWJsZSB0byBleGVjdXRlCisgICAgICogaXQgb24g
dGhpcyBDUFUgdW5sZXNzIHNvbWV0aGluZyBjaGFuZ2VzIGluIHRoZSBDUFUgc3RhdGUuICBUaGF0
CisgICAgICogaW5jbHVkZXMgbGVhdmluZyBFWCBzdGF0ZTogaGV4YWdvbl9tb2RpZnlfc3NyKCkg
cmFpc2VzIHRoZQorICAgICAqIGludGVycnVwdF9yZXF1ZXN0IGJpdChzKSBhZ2FpbiB3aGVuIEVY
IGlzIGNsZWFyZWQuICBDbGVhciB0aGUKKyAgICAgKiBpbnRlcnJ1cHRfcmVxdWVzdCBiaXRzIHdo
aWxlIHByZXNlcnZpbmcgdGhlIElQRU5EIGJpdHMsIGFuZCB3ZSBjYW4KKyAgICAgKiByZS1hc3Nl
cnQgdGhlIGludGVycnVwdF9yZXF1ZXN0IGJpdChzKSB3aGVuIHdlIGV4ZWN1dGUgb25lIG9mIHRo
b3NlCisgICAgICogaW5zdHJ1Y3Rpb25zLgogICAgICAqLwotICAgIGlmICghaW50X2hhbmRsZWQg
JiYgIXNzcl9leCkgeworICAgIGlmICghaW50X2hhbmRsZWQpIHsKICAgICAgICAgcmVzdG9yZV9z
dGF0ZShlbnYsIGludF9oYW5kbGVkKTsKLSAgICB9IGVsc2UgaWYgKGludF9oYW5kbGVkKSB7Cisg
ICAgfSBlbHNlIHsKICAgICAgICAgYXNzZXJ0KCFjcy0+aGFsdGVkKTsKICAgICB9CiAKLS0gCjIu
MzQuMQoK

