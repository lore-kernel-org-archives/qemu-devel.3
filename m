Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BA2606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AJtD2lS1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBtZDACC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYudb-0005xq-CY; Wed, 02 Dec 2026 19:25:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudY-0005vj-JS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:24 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudW-0005lM-S7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:24 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306Xkt1942515
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=; b=AJtD2lS10BHcWllU
 mAyUGF4wFYNpIcgnCCAUiU3+jiI4ADeQikcc2cAREfzXwbKAt6egkoGBlaIQIeOp
 KFIF10trddJtL2zyhiPbhKtGXfPrllYW0zhBk6onsIuKerTDgD/yoUsfKwIqHr++
 mF2qIlUpO0HxB9vyF04xwTrQ+Y1IPcM15/Fa6c3wE9VdhPDVP2evhiD3znxI6AyR
 QU7wrwJwxgCFxWF6UCZXLN53QPzU8TujiTJhdShLWo7dFB+AGlqSPp2DeG0xK5AZ
 JIFR6sNTg7znlSiiAjdkcv99MRkNTgz4CjLlOElCpuKXAnMrD0ezXh5RjrUKK9nD
 NI6xXA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y2t46-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38355b03cb8so12872263eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257521; x=1796862321; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=;
 b=NBtZDACCA9jPB2HiViAJXUnglzikdU9etu7yTvLrHqBhbN7vP2D2pSJsuK8t5ZK1xW
 mIgNP8hLf/m+za3wr7dmB8eJrjtTgIiN5J8PD/6A4fCVEl4zR/x6JWAKfExoZ8jvqa63
 S72+m+nlPr41tSpWoIBD9pMGhTRmDr6X8KLSgi59DW6OyXSf0Hfrr0cvuy69LoD0ZeXk
 OUXu/QXh96qM4eenFi4ExHX5jemTGyIaWZ1ILKqONDfRthIFSlH6GPu/PsY+rIpUPPqe
 3dRU/4plNZY7EMp10qEO9va3qhdwF5zz1No2sxtWJxXnWdgbcDnEeBgJzOdWpO/Fqs5J
 z4+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257521; x=1796862321;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=;
 b=R4xkM3GjFYxuKh6dQGDZQzoeMvf5N4/mXPaJa883maDFiqBCdTuKv/dup9f3KUuRee
 uOd4ttTUgEjlbo+G2TPcL40TB5laKR+GL4YjRUlgLakwHGnkuES18HqcQCvUsywoZyxC
 pBRDqs2AvMRsSSR8/lelgC1M6e0A+HIEUvJH9MTfERfBeH197mkXTQ9hgt3ckMbKROJD
 jS9yedkYNhnFgQzj1wKvJHa/pkovgAGhl/Wr9Zy9jzvz+cyvhmT32EAI77gyYxitjKaN
 imGhHxKojuAQ9UpjIptYYqw3R1ExIcSvDawfnNn+mb5Mk8MI0ej0HwDW+nDAOPPmQISb
 mqPQ==
X-Gm-Message-State: APuU4Z+UOGkFGQrjXuPUOp8jdUezwe9SK1b3u2qbDGI3dJ51qufyeqSs
 U7Ny8pNfv+3xkU3Zx5+AT5VcD1yq+30SKJo0u/4LMySBm6vKg+eP+AsLzwRMHu6ac9rhQVSUrOW
 TUP8d42MPluh4tgw3pXiVx55MFO4j9lQmR0xZeFkLDBYwW91rGzqlzlGHmtp62+FYfQ==
X-Gm-Gg: AZFdTZfSH539YIuQF76nV+2W6uZ3DXf0B1EQVPs3F2hombpQczbfo3wwyYU4RAK2NI1
 PWZXqx6+kkmMTHLvNjHUGGKjiShvQMxaToHNunW0bWPXwWNB0bvrgEvIh4GTkrT2j4SNgsMkx82
 yehjYZgxRZvLD/+TH9JFGmaY4o1SvyeHbp+PnwT2fVIFuSdLj0QC6IDK8oeWlHqL50FXrpGKWPf
 cBvkFBpiL7wfGC1+7Db494dyclxVb1OkeOPAlu4h3lfsuUixXqBS6PLt2fmHg2KkF08CX0ZcdEt
 irOn/kGXceUYB/I85oGe8RDdwq+VAIGX38zLBuLTgtAeiPnJ6Gfy5pSza3bizjcT5RFwIBUwsYe
 cNQ4ySJtxb445/mUfzQu5QOOsPV/arW5DALd00r5uDpV9Nb9q6p+iNfCqIgYlXx/Gn4erW3zMb5
 QESQHhHboP7t7A/lZxOc5Q7w==
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id
 5a478bee46e88-3870db0f2b7mr9820551eec.15.1796257520422; 
 Wed, 02 Dec 2026 16:25:20 -0800 (PST)
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id
 5a478bee46e88-3870db0f2b7mr9820522eec.15.1796257519539; 
 Wed, 02 Dec 2026 16:25:19 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:18 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 4/6] target/hexagon: don't spin on a pending
 interrupt while in EX state
Date: Wed,  2 Dec 2026 16:25:11 -0800
Message-Id: <20261203002513.2619922-5-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
References: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: DUFDqlO3N_EFePAfgUvmawpnvrwBAje8
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b10b6f1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RiiiiAU2fe473hKEmJoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfXxv2Oav9ykzQh
 o1MYH1PagCgHteNfETzj8g7Tk9IXB1UgpfOhFdMzctOIKFDKG/9MPPr1AOg1eX40GtzCxjOsX7u
 y53972iVcDVfWLgdundbVRW2pv6/Wc9d+djgRJ9refEcZH3BIntf1j7fBMQ+WWD31/zfAjpUqHD
 6yC5OZ07rvn9A/HPeX8xY7UFOUu46lwipJYisFnG1osgbu2V2FKc660tYxW9Fj2XHIAz2knTZIZ
 gb9mRvBEGmkhXNl7ObR7C3uQmcZdvaiYLGm90TwsFE2JdMb7vBb3BkRtOBct9dWoS1AekSalWSb
 1GptAMnbWO3gRvg2G3YZ0f8TYCCgdS5aHhNJJDB18siY0eYCzd9J+AsimZQ1oYCOjjcwdFKJJqM
 0js525EPOXCRTi/RwEps30LePS1G6IKiW+hHmdsHYDV5vjcqPEU99L/0/Cxml6lEl8Sb+LemoaF
 Xz5sRu+lI0fNnh4xKfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX7newrmEDJjbY
 czj8x81jTRpEfCmF0PjAG3tJf8zGJDGP/rb1S+LCXPAWgXxL5Uw5xi91Pebd9C/vDo0t9nLD574
 AmAG17bWil/IARj8NwxAYEOUV2FEFnE=
X-Proofpoint-GUID: DUFDqlO3N_EFePAfgUvmawpnvrwBAje8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030001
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
aXQgYWdhaW4uCgpSZXZpZXdlZC1ieTogUGllcnJpY2sgQm91dmllciA8cGllcnJpY2suYm91dmll
ckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWlu
QG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGFyZ2V0L2hleGFnb24vaGV4X2ludGVycnVwdHMuYyB8
IDIzICsrKysrKysrKysrLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9u
cygrKSwgMTIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vaGV4X2lu
dGVycnVwdHMuYyBiL3RhcmdldC9oZXhhZ29uL2hleF9pbnRlcnJ1cHRzLmMKaW5kZXggNTRhMWVl
MGZiNTguLmEwNzVjYTI1NGFlIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9oZXhfaW50ZXJy
dXB0cy5jCisrKyBiL3RhcmdldC9oZXhhZ29uL2hleF9pbnRlcnJ1cHRzLmMKQEAgLTM5MiwxNCAr
MzkyLDExIEBAIGJvb2wgaGV4X2NoZWNrX2ludGVycnVwdHMoQ1BVSGV4YWdvblN0YXRlICplbnYp
CiB7CiAgICAgQ1BVU3RhdGUgKmNzID0gZW52X2NwdShlbnYpOwogICAgIGJvb2wgaW50X2hhbmRs
ZWQgPSBmYWxzZTsKLSAgICBib29sIHNzcl9leDsKICAgICBpbnQgbWF4X2ludHMgPSAzMjsKICAg
ICBib29sIHNjaGVkY2ZnZW47CiAKICAgICBCUUxfTE9DS19HVUFSRCgpOwogCi0gICAgc3NyX2V4
ID0gZ2V0X3Nzcl9leChlbnYpOwotCiAgICAgLyogRWFybHkgZXhpdCBpZiBub3RoaW5nIHBlbmRp
bmcgKi8KICAgICBpZiAoZ2V0X2lwZW5kKGVudikgPT0gMCkgewogICAgICAgICByZXN0b3JlX3N0
YXRlKGVudiwgZmFsc2UpOwpAQCAtNDA5LDcgKzQwNiw3IEBAIGJvb2wgaGV4X2NoZWNrX2ludGVy
cnVwdHMoQ1BVSGV4YWdvblN0YXRlICplbnYpCiAgICAgc2NoZWRjZmdlbiA9IGdldF9zY2hlZGNm
Z2VuKGVudik7CiAgICAgZm9yIChpbnQgaSA9IDA7IGkgPCBtYXhfaW50czsgaSsrKSB7CiAgICAg
ICAgIGlmICghZ2V0X2lhZF9iaXQoZW52LCBpKSAmJiBnZXRfaXBlbmRfYml0KGVudiwgaSkpIHsK
LSAgICAgICAgICAgIGJvb2wgc3lzY2ZnX2dpZSwgaWFkLCBzc3JfaWUsIGltYXNrOworICAgICAg
ICAgICAgYm9vbCBzeXNjZmdfZ2llLCBpYWQsIHNzcl9pZSwgc3NyX2V4LCBpbWFzazsKIAogICAg
ICAgICAgICAgcWVtdV9sb2dfbWFzayhDUFVfTE9HX0lOVCwKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIiVzOiB0aHJlYWRbIiBUQVJHRVRfRk1UX2xkICJdICIKQEAgLTQyOSw2ICs0MjYsNyBA
QCBib29sIGhleF9jaGVja19pbnRlcnJ1cHRzKENQVUhleGFnb25TdGF0ZSAqZW52KQogICAgICAg
ICAgICAgc3lzY2ZnX2dpZSA9IGdldF9zeXNjZmdfZ2llKGVudik7CiAgICAgICAgICAgICBpYWQg
PSBnZXRfaWFkX2JpdChlbnYsIGkpOwogICAgICAgICAgICAgc3NyX2llID0gZ2V0X3Nzcl9pZShl
bnYpOworICAgICAgICAgICAgc3NyX2V4ID0gZ2V0X3Nzcl9leChlbnYpOwogICAgICAgICAgICAg
aW1hc2sgPSBnZXRfaW1hc2tfYml0KGVudiwgaSk7CiAKICAgICAgICAgICAgIHFlbXVfbG9nX21h
c2soQ1BVX0xPR19JTlQsCkBAIC00NDksMTYgKzQ0NywxNyBAQCBib29sIGhleF9jaGVja19pbnRl
cnJ1cHRzKENQVUhleGFnb25TdGF0ZSAqZW52KQogICAgIH0KIAogICAgIC8qCi0gICAgICogSWYg
d2UgZGlkbid0IGhhbmRsZSB0aGUgaW50ZXJydXB0IGFuZCBpdCB3YXNuJ3QKLSAgICAgKiBiZWNh
dXNlIHdlIHdlcmUgaW4gRVggc3RhdGUsIHRoZW4gd2Ugd29uJ3QgYmUgYWJsZQotICAgICAqIHRv
IGV4ZWN1dGUgdGhlIGludGVycnVwdCBvbiB0aGlzIENQVSB1bmxlc3Mgc29tZXRoaW5nCi0gICAg
ICogY2hhbmdlcyBpbiB0aGUgQ1BVIHN0YXRlLiAgQ2xlYXIgdGhlIGludGVycnVwdF9yZXF1ZXN0
IGJpdHMKLSAgICAgKiB3aGlsZSBwcmVzZXJ2aW5nIHRoZSBJUEVORCBiaXRzLCBhbmQgd2UgY2Fu
IHJlLWFzc2VydCB0aGUKLSAgICAgKiBpbnRlcnJ1cHRfcmVxdWVzdCBiaXQocykgd2hlbiB3ZSBl
eGVjdXRlIG9uZSBvZiB0aG9zZSBpbnN0cnVjdGlvbnMuCisgICAgICogSWYgd2UgZGlkbid0IGhh
bmRsZSB0aGUgaW50ZXJydXB0IHRoZW4gd2Ugd29uJ3QgYmUgYWJsZSB0byBleGVjdXRlCisgICAg
ICogaXQgb24gdGhpcyBDUFUgdW5sZXNzIHNvbWV0aGluZyBjaGFuZ2VzIGluIHRoZSBDUFUgc3Rh
dGUuICBUaGF0CisgICAgICogaW5jbHVkZXMgbGVhdmluZyBFWCBzdGF0ZTogaGV4YWdvbl9tb2Rp
Znlfc3NyKCkgcmFpc2VzIHRoZQorICAgICAqIGludGVycnVwdF9yZXF1ZXN0IGJpdChzKSBhZ2Fp
biB3aGVuIEVYIGlzIGNsZWFyZWQuICBDbGVhciB0aGUKKyAgICAgKiBpbnRlcnJ1cHRfcmVxdWVz
dCBiaXRzIHdoaWxlIHByZXNlcnZpbmcgdGhlIElQRU5EIGJpdHMsIGFuZCB3ZSBjYW4KKyAgICAg
KiByZS1hc3NlcnQgdGhlIGludGVycnVwdF9yZXF1ZXN0IGJpdChzKSB3aGVuIHdlIGV4ZWN1dGUg
b25lIG9mIHRob3NlCisgICAgICogaW5zdHJ1Y3Rpb25zLgogICAgICAqLwotICAgIGlmICghaW50
X2hhbmRsZWQgJiYgIXNzcl9leCkgeworICAgIGlmICghaW50X2hhbmRsZWQpIHsKICAgICAgICAg
cmVzdG9yZV9zdGF0ZShlbnYsIGludF9oYW5kbGVkKTsKLSAgICB9IGVsc2UgaWYgKGludF9oYW5k
bGVkKSB7CisgICAgfSBlbHNlIHsKICAgICAgICAgYXNzZXJ0KCFjcy0+aGFsdGVkKTsKICAgICB9
CiAKLS0gCjIuMzQuMQoK

