Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3D0606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SR2q23B2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AHvchMSZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc11H-00026n-4W; Fri, 11 Dec 2026 08:50:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc11F-00026E-Sn
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:50:41 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc11D-0007hd-UA
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:50:41 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p3xR130684
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:50:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=1v78YRlH1BieCHljNaNgA5
 Pl3TP0tmXc6jL4kITm+oo=; b=SR2q23B2kNMPsLCgCeYSEw5LAKUKKbNi1aAvWq
 iGw7dH87XLaIoDeLerbm866ctEBkRbIVzJCfbikOj+/7PR2MExhhdap8cf0dBG1I
 LjqOQTKycbl21x1ZLdSfbtfD7mdZiPQ2MYBQhm/YtFuk+dLTG2MDEGFDWmHeD8Ov
 roE4gI1jDkWW4/hrnMCorE6dBaclbXDebx8NDRKcPgsjZMiOT91j8aKOJijso5ca
 kOQ1hEwU0RuYgYJy8bxJcecuCvZIlNuj7iW4KwyYoCKwa3qKp03qdQ1o9zGuqZQS
 UgvF+2R0T4RnFBe71edsHrd5qJ1cEAbNrRZ44P6+R87iB2ZA==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com
 [209.85.161.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hg7x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:50:37 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id
 006d021491bc7-71adbb7d16eso739735eaf.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997036; x=1797601836; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1v78YRlH1BieCHljNaNgA5Pl3TP0tmXc6jL4kITm+oo=;
 b=AHvchMSZCqMzVKqL0mIC3WQtlk26POHk/GLzkY1aRNDJGboPkAFlMKy3aY9L9/oHsF
 hPk0+S+HyG/nIlcXFgR2iSkm6NrmXO1KWkPrfhY7m9wYx+ALdq+mLTLk5Cjq4MMJ1q77
 s8T3jN9+xLugJlcU5h+glq1VL4JTmZ2jUtQWTS47tZg6LHd7ku/t32+Du2zMOCbThR6T
 qTrmeJoZwn7XjAGXM9bs6jDHFPcopIP+Qfzcx8qjeEdGY2LDVG1oz68BHO2kNnuIzxnR
 qPiR+0YK3gizefLrbRjIgBqAhpA+6Sr18LsmEFT4lkxLH33owetJdHAlUUAFctHOuxlK
 20IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997036; x=1797601836;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1v78YRlH1BieCHljNaNgA5Pl3TP0tmXc6jL4kITm+oo=;
 b=dDMF0lsAVE5GPiGK8fR/PQBxJWHGPZ5RdLZamC/KAoOQe9HN5dIpT966RbdhUalcNE
 324z3dNrQv8dh56I3B7Kt7MK7vm4txWgKM4WvItgRHnlBH+eLTN9C3H3dea2FKd6Td1O
 6gXbJeKQ4x9p/yukh49urDL8Kv36xd2OapMj71IuYdSE/+DWuTEdDBHHVsO5KujRLiCI
 oZAZ9K3JkMrBE3sMUClaK3drwU0CEVZNAgLIdAApUrn1fRxnDYm1AaNB8oLHkgT/Wvkl
 leOcqWAuHBuQcNSuHW37+3m+W5ADXEElEty59qYV/LrM1igyizqm9pu6rPy4aiGywD0A
 GLMQ==
X-Gm-Message-State: APuU4Z/3fMWJWIo0f026RQA4J3gFOT5MuSPdEC3kmFeC/OfnnWbyKrZ6
 EVX37JjUsqaPJe/vXykNSdqeazdI9l/y4MeYmeRK6LopGBVsp4AuQCnv9wMRsXKgnfD5zamImWq
 RgEXUDpWKMaMaalPaSdK3R1HVS4FJbWiktNgxJEa22Qb4rWxX4wq2hm7rbOVNiNsuKA==
X-Gm-Gg: AZFdTZdgIOa3y6EX9LP/9v5jdPk0fZ9194ttJOtuzaLZ0moHiJZgsI68mzm8MVcnlhc
 DW3+z1k3lZjGNVl8iyQlfjYjF7nZQuaIH1LdwBa6PI8qJTrXe0XmIi/9fDFuj9S/QyS384wFb8b
 DOaVByz3jwDx63ICez915qWBoFCXnKJvviYoApy03126qxi3+/kkccovnIZ+vA8UBIkm3T0eAws
 /VGIgFP0gIwDmgmeTQEbcn0BFSYC/CbbqgR8TQmR5Ih6RY7DV93igZX6AbnT7Y1ag2JJIeT//YV
 pC5bz984fBXyTMNDUUj2m2iNCwyv9wvRsy+gIMW+bnjIx4F16SslybaeJ8hL2zpwYQC2K48U1qS
 SxCxmYKGG/8qZKgHfvk+IpIzBj6I8GalvLCQh2BPRivAirKBaXgmZRI8iD4Vtb6wt74/YnNwtTY
 s/mSilyHFa3zsOy+qBQZ9Ztw==
X-Received: by 2002:a05:6820:1342:b0:71a:de33:9235 with SMTP id
 006d021491bc7-71c517926f3mr786103eaf.42.1796997036327; 
 Fri, 11 Dec 2026 05:50:36 -0800 (PST)
X-Received: by 2002:a05:6820:1342:b0:71a:de33:9235 with SMTP id
 006d021491bc7-71c517926f3mr786088eaf.42.1796997035801; 
 Fri, 11 Dec 2026 05:50:35 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5069c0d7sm1944744eaf.1.2026.12.11.05.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:50:35 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com
Subject: [PULL 0/1] hex queue
Date: Fri, 11 Dec 2026 05:50:31 -0800
Message-Id: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5qb6CIM8G9m2
 bGw8kTom9dy21VxLYHOrc8rrn1WqDgRWhUt9zG9URm3cL/56AOhk5dQvFZYI1U9IztLwCOAAQC7
 3OokO0NncyVi/DaaT4QivYTJzir3gzqx9G8MiVjb8gCJTNI90we6ETJjOiQBE+IrmSGREG6H8GM
 VO+ka2JxC5AWC/SdC/EC7W7v9u8rMoQZ2Aq25LdNIGTMGusTi73QENX7Bn7WyNcBzXbJ9A4JHO5
 JHSu87YzyJmxoEHmhHMXEc0m9y37UwLiTwGEnF5gJEqIwg8RgetJrDGpG0X1bYsQ6n57ocKi7lM
 g2p0AclQZWUt5zP7wygD+L8D/LYmItpA5pbldHsMBt4uLhmMuodXW5tTgIv6blrOG2t9dwhWZRK
 f9jQGxfA+MtPm0pCEhykj555wXc+po6tS9kbN9vSkKn/JaSSTujU6UNm2C1ye6xFusnq/5qWQmg
 zKubCIuK6YlXHWi+jGw==
X-Proofpoint-ORIG-GUID: orJzDhBj9f5ggtIUgk2LVLjlxP96jdEV
X-Proofpoint-GUID: orJzDhBj9f5ggtIUgk2LVLjlxP96jdEV
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bffad cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=QgaCd1nT_LxcZhNOhxwA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+1+ARbWehzJy
 h4hC0unJSSmSCQJIyUIz5PLLSsyVpdF37s+XzZDF9PrV7rVq0QnXoOwAjCWCQSGwTsyrnlciuKD
 j219HXy+TN587mIXLOEzh9ZVm72JiSI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCAyMGMwNTY1ZGVhM2NhZmVlMmFjOWYx
ZTllMjhiNGVlMmIxZGY3NzQ2OgoKICBVcGRhdGUgdmVyc2lvbiBmb3IgdjExLjIuMC1yYzQgcmVs
ZWFzZSAoMjAyNi0xMi0xMSAwNzowNjowOCArMTEwMCkKCmFyZSBhdmFpbGFibGUgaW4gdGhlIEdp
dCByZXBvc2l0b3J5IGF0OgoKICBodHRwczovL2dpdGh1Yi5jb20vcXVhbGNvbW0vcWVtdSB0YWdz
L3B1bGwtaGV4LTIwMjYxMjExCgpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8gNGU1ZTVj
MmZmNTk0Yjk2ZWE2NTgwZTI0MGY4MjhlODY5Mjk2MTJkZToKCiAgdGFyZ2V0L2hleGFnb246IG1h
a2UgU1NSLkNGSSB3cml0YWJsZSBmcm9tIHY4MyAoMjAyNi0xMi0xMSAwNTo0Nzo1OSAtMDgwMCkK
Ci0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0KaGV4YWdvbjogZml4IGZvciBDRkkgU1NSLkNGSSBtYXNrCgotLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCkJyaWFu
IENhaW4gKDEpOgogICAgICB0YXJnZXQvaGV4YWdvbjogbWFrZSBTU1IuQ0ZJIHdyaXRhYmxlIGZy
b20gdjgzCgogdGFyZ2V0L2hleGFnb24vZ2VuX3RjZ19zeXMuaCB8IDcgKysrKystLQogdGFyZ2V0
L2hleGFnb24vZ2VucHRyLmMgICAgICB8IDMgKysrCiAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK

