Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09062606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWWwCKbg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zog1PDnA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0tR-0003jb-1Y; Wed, 16 Dec 2026 21:06:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sw-00037V-Na
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0su-0002ap-6L
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:22 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu0rH1747341
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=; b=NWWwCKbgAbBmbHPW
 rTLNX/iwee+NbQNUXTqi2wdRAS1udTrhVsuYoY6q+tKuh8pbim3XjX0gUuaRbRJX
 U1Pw2FDbL9e7jqc9evcdvzn14ZS2rmojBx14Q6k3WrAorlK/eNPlISBOfhJaiaAS
 lJ1SCMSbMfQSe8kvuOPS5nSLTsfh1skMZIuhN3ymQXijv6HDpUzt7VKax26o5kKL
 E7DemuEen6Dz+cJcu6HUxHQFrBrw2tQYUqoeQ3GXhb60An9BqZPz5JGcpAMaEAwG
 GOj0GiRWqx9dkPefMOyjXOKVT43SnHtZ3uC0EFMPsCr093hcgkOalLONeHNd3NPq
 Y8LECw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsug8k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38a3b2cd6aaso490411eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473168; x=1798077968; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=;
 b=Zog1PDnA+67XK8RaaS386Rn28IuokLS6OjCD08tmbdYnLHLhQd/07qoaS3FvtX2ao1
 BcobzsyylYazogTlhb/HpIvRfb2y9qnZWfKgr/lIMwq+fGLEdbNTCAURy56TUpNnaLBJ
 1hZYxqzarURgX5uRWLwQrcgh/1fuI5CfQLvXnArOF1CutQBHasbwSyOTzjspk9gEtRk6
 jAIB8vCjMaFH7a/R+jNQ9abLPu4XDHyHdKc68SRmOELhaczm0pbcrw6mdZV/w/STuVl/
 FOH7j0xDzxI6i5BDH+CqUPOFtf2tNMEWxg+huKREgL1borHQuSA1BBJn3GHck87jsh2z
 i+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473168; x=1798077968;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8/JGbjltNlR7jm3aEcsuhSp9QEhMQw/RFc5DQOmb5uE=;
 b=qX4LeSB12BodSGaEv/zSjnWrYzJYPh394vycx8y8MPMQM/u9rGMUkb3QBUvnhp/ePU
 52x1ErzoW4XxtvQyZbZt1OIp80Xsabgri6sPhIPTf9at59F5EN2eHGMPfdOfWb1/BfKI
 UigrL7SwdFkqiP5UgggtBvXl+1OZvv4znBC6bh1x8o7EnYYk+OwJ+PPDFlr1SAxPm1Vo
 R1C4/8H5fRfVdQRbLqAwIsR3PMh/DU4nF6XjFxBvYAbi/gil8WmKQl4YBHctLRLOejEG
 syXm9YpnNvYCFamZAb/Ko6aVOXPNXmLPVl8SE1Ho9c6+uI7yhqgmuLttYVbYeEx0bVKi
 iZGQ==
X-Gm-Message-State: AB4q+uGDU/kK/bemLybxYpjtQFw8q3hEq4CiFYv32gYxyvSTb8jlajOR
 8IrwkGTVc8FwoXaf82Zf+Qkp2I7ehi7sQM1U9cDApNhBvrJ1JMpM/eHq9jPKceT83KT1tYLPuYi
 N4MgxjVEac+TQ7wec0oVHuOf4rSaQbmp2vWDAINLlsDQCaL6k7iObojgjiDN2t4wAfg==
X-Gm-Gg: AZFdTZe8IgkJs+pAAMUG9BF/E4ZKxLikaTVbxemSw7fZnc1wCFjxyKOTxn0xcDUL27H
 lt65J/CPHQ16ehmsK76qoioODH+E7MsiJ85bHf84MnL40WEJuRQqGtkkD52KVieVqQvNbrpdA/6
 Jl+BRSWYoJtC6Cckx76C85Vr+YBEm5kamOFYfV265ZQ7fvzhKka7WPYNcbPIG26BGmzRdq77CjP
 gON8wuC/P9obS9cRVEgn/C3KvESxyWwq1M2Afukroei1JAF9t9mK8YRiPejE6DsWRNMAORw80AN
 wBCj4miws/jkhqSgjJgMPetWcu9i5jMNySFaBqYEqUgscZn2PLfyDEq2q5qxhKFPlN4cs01TM7K
 K/R6H2pNwWp+Try1Mr67Vtd6nKVjwbyjERwhItbTGf3Lnm6tnJqby+inh0qPMZR6KPcCfoqleyR
 DZ3xix/ql3heiIl63s5K/ceyedEUYEHrEa
X-Received: by 2002:a05:693c:360b:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38a725ea857mr295995eec.17.1797473167697; 
 Wed, 16 Dec 2026 18:06:07 -0800 (PST)
X-Received: by 2002:a05:693c:360b:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38a725ea857mr295965eec.17.1797473167163; 
 Wed, 16 Dec 2026 18:06:07 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.06.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:06:06 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 33/35] target/hexagon: don't spin on a pending interrupt while
 in EX state
Date: Wed, 16 Dec 2026 18:05:01 -0800
Message-Id: <20261217020503.579134-34-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b234390 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RiiiiAU2fe473hKEmJoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: F97MGPUuvtwGTriKOeBSgsrVVIYjaPKp
X-Proofpoint-ORIG-GUID: F97MGPUuvtwGTriKOeBSgsrVVIYjaPKp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX/w0ruEMZqh2X
 8opnDCcI7c+A+RLeZKuIxGjjXAGHfnLH9p+Y/AiE6oQp3NvzHss0wX6ZO35NnApO7crXIsTUmc1
 W1Z5FbYsTy1AKA0H5oCWSAWaN/C2nTCs+sjkMwA/tcgkhbSrg+tIlq/4erpZHugFan2rpKYs/Ti
 b+IFHqck2rvwWERB4/mghKiWO8FO9O84Mm9J2f+r/VFH4r7ZEnMnMREEDk/Tyn4725SM0BI6/9R
 ku7W1GKRIdZEP9uc6PaAm4gHYpcRYpKxhdLZmQvWVIaKeHeZJ9/YrVITInxxQVDqdsvsUhpLa4s
 iQQcP1RbuHOebntwyYCugErvJIwWulbYXw0cm2k59XLAMgCZBh6a8lVMSFm8Kx05JtszkLK/ny7
 p9H6IVDfSf1lz6ggz89Du8B7M+lDJphdNfPl6N4qOkIvx1Yx1HBwdnwdDZ2bhjMTAmhQUQxENvz
 yoS/c36kj3zHPaKhpyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX+jbh3xDydzsM
 bIyNT0IF5cBz7iQN07WJdZQEG25sFDwP/tR613/clXgvNWwLi5qdx3nzE4tjpwMAtuSdXMQZY3l
 HGw3MbfSTYJWN2nYsb7MVrvbyjifTPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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

