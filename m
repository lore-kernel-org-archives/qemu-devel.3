Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71E0606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BU6EQc7c;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HBqj4wAI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYYUS-0003r5-25; Tue, 01 Dec 2026 19:46:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYUP-0003qV-RT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:46:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYUM-0006sB-6r
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:46:28 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1NUofi2216340
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 00:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=sP8hcR7lswGDArd9Cr113WWMG+hWAaAwRxY
 s+4wz8bc=; b=BU6EQc7cqjZKfao1TJdzFvpSEFL+vFQouUS78yNpL66egoDq4tT
 Owp+4tRxHPXo5hGxzNXw7qKL3sm/CzRHV/qdwKCoQ7/mN6FcwTne4PcKGHRfgYPv
 q9j2LLjI4GDJhKylf4c2uoks1ylShZt9zigNXQfWeVRJrWnz0eWCpEAQwZwD7JQV
 VQDSzDSmZumR62Ty72Wi9dfCT6xJDJ7VsNbeE26OYx2VKFjr4ccgH98S45cKoXWq
 t3sIbeyb685K6y00hCqL6zyaMpqimDOOjDzcC//KCQ17+ANLpqQSZJrERoGlfBpj
 hnWN7riOmYaLuy7dt2kWWxq2/0/V2IwDNMQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m90yk8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:46:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b4ca90ed93so7812438a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 16:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796172383; x=1796777183; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sP8hcR7lswGDArd9Cr113WWMG+hWAaAwRxYs+4wz8bc=;
 b=HBqj4wAI4bzLmrEwd2oMkhjJ1IoK+GO7GGnSWOb1ew7h2bxJWl79XMpThi2z9WAKp0
 +rsR4ZjSnOHs4WbyENsBhDBDCtEPVrEyq5uUgjMpIfb6ZNFKuz5k2fwnzasT/YCEqHAB
 os/O9AzkNFdGNpwVy03YaY2vg32Jbntdx5PS31Mn0nWBSYi5sjCb5OfinzFYKb0GZknT
 RQwGyZ1s09hqA5Cus3GSAQwUVLARLvdmeGD6uDP4uoYUaEHeNqrPkINco32XuDp/kwL+
 Dbk5SnsSjHM9RllAgEZcqrGx0+2FZnTLT6JobawL86RKaYwGXKrkJAHIg3YKTlouecSS
 zHsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796172383; x=1796777183;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sP8hcR7lswGDArd9Cr113WWMG+hWAaAwRxYs+4wz8bc=;
 b=1yq3giYudoc2RkBIrcs+WLysHtcO3o/y5/AnznkEf1Uwnr0Vosh/6iUO9yNBKCtq/T
 3HLdHWmvbF25867GIHxfjkgVTgX0l74sVl5lQ8N1ywlLCT1Tk9TCj2mN/jSwKGUV8WEq
 B6zeb3b8Je2Kd/4O8wW30Yu7omRzko65GOTCj8+IH3a1PMbToWiy/5h+hRxg2J27S99m
 yhqOcXl2/Kt0SQrYFDajljYEUfUTqoEcRs8O52/PpCf6lLdlus/a4sZmCjmd5rxu+U4J
 LzNOM5DX0e+3MNXkh2vFxdvZAgOb74fNN+YAhOWgTNYld4bcuCKolKCghzcXTHh9s98P
 H9DQ==
X-Gm-Message-State: APuU4Z8szpgDA/qAgmTVl1yBhSP4n/254+689rYfsC6Ei7Y4qlFBW2Zx
 mccc2kKlNqmMw0O2FpbDwutlk31TIpshny3x8fchM3JOuYNSYRVZ/rxPKsRtbsC26na9Ebi4cR2
 q0fvekMIRwvELn9Bf9Lxq4ksjG67soeRxA580XdQAap/f6ClKokvYJVyctoZJhlq3uw==
X-Gm-Gg: AZFdTZeXq2GZva3tnJ1PLwb7Rludk9b+aicATxAZL3XYQUCwWzURf9noGLpzE2iv/2K
 gvyKNRufWQ3p7UC8uWgLk9BjX7Gwd9TR1boDCIsVQqjXYkINcCpo8MbHT8vH+YxGltcgSz2kWut
 BPms55Kkt1cmZVo/gPmMD5vFsKEG9RFm6eMoc0iC8YZCfRxj9/0trK15TSXWYu3T5W0TV/Hk2uE
 fCOJJ6/iHgmotO3XrBfN3UbjgaWVBncBYBB8AebVf1HfXgGOa+1jzsqQL6dan/QZ/QMqyrjaMS9
 V2GIOSddgL207sZ4kKOuIdPuT1dswUqXdOClYEx3COmDlHcr2WBdcDq/UsRuSM9CcvPDKzkpxKj
 4iFawyS3aqKFO2bec0wW3J8Ioo113CcSesSu9cBqc5GRSqOJm4u4HgHpyI+48ESFsyHvRh3SRQi
 29l6x5FGhACKuujAyuR3gdFq/QI9IoCa2rws8M
X-Received: by 2002:a17:90b:554d:b0:3ad:d29c:5e64 with SMTP id
 98e67ed59e1d1-3b41c9b361fmr38379406a91.65.1796172382843; 
 Tue, 01 Dec 2026 16:46:22 -0800 (PST)
X-Received: by 2002:a17:90b:554d:b0:3ad:d29c:5e64 with SMTP id
 98e67ed59e1d1-3b41c9b361fmr38379390a91.65.1796172382322; 
 Tue, 01 Dec 2026 16:46:22 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm29510776a91.0.2026.12.01.16.46.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 16:46:21 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 0/1] 11.2 - Build fix windows-arm64
Date: Tue,  1 Dec 2026 17:46:02 -0700
Message-ID: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfX6CrZS5kO+D/G
 GkEMbWBix5LG+EEbM65MTG2WDB1vYjVAiTyP/cM1TiX5bNCGcLRmvNLXDGMjdJ6+lyEa50bKN8V
 sTfkzNuy/Z98FTVxuEUiCxwUkAzEZHCUphSfoK6xjRRZMuf3cm70Lqa9xkWeg3BuJlqMh1kMiSr
 UT727kp31PAIm8ITeGg6SIv5ENxvMD18EQeChBGgErpImO65XDg5rF6ZxuDag2PCA2bjUnoglez
 f+7XtiDJo9Rn3Jyk7X3CCrmBtF3RiWMv5hH/7txAGmsZenIAWSWh0w828QhIkBmNW6sPaF9uRk0
 cwnoeziTlPApvnqK698vMVrZjwMd5NgXeFaTLE7V1S21+qdYOhYwM95/PT+aSeYLpg2CgE15/O7
 nRZ9+EQNd1lbYCO5Uw1hbD2b6TudBglmGBJDNojng88EFfrE/t4/XBT4hfRvJcLYShkRCC8X+aS
 FPlzjrYT5WOMsE7VWrA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0f6a5f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=-AnQz9JOAAAA:8
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=m4TULzdKDPW_BSr28BMA:9
 a=iS9zxrgQBfv6-_F4QbHw:22 a=3bnadFWGKyIZm4bBUiDd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfX62SY7irQTLBi
 +cCDWVVmRC+cY/VHCGIEMCn8xZHYs6quNAOe1JFmovy24/vzpH4f0kubMaKyTybg8vRLz56sQNs
 biZyNbcpan9pHJgxZPePhq0fd2FJ1+A=
X-Proofpoint-ORIG-GUID: ef3xAWUyiwVHcDeN-j75yx59_Io-aC4J
X-Proofpoint-GUID: ef3xAWUyiwVHcDeN-j75yx59_Io-aC4J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020002
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 3c061218fcf37a98c944ecb88cff56f94f5c0a43:

  Merge tag 'for-upstream' of https://repo.or.cz/qemu/kevin into staging (2026-12-01 07:34:03 -0800)

are available in the Git repository at:

  https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/build_windows_arm64-20261201

for you to fetch changes up to 36dcd51bbd87168879a29620e8bbefe678d82c12:

  meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp (2026-12-01 17:45:13 -0700)

----------------------------------------------------------------
Changes:
- [PATCH] meson.build: windows-arm64 build fix, (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
  Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com

----------------------------------------------------------------
Pierrick Bouvier (1):
      meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp

 include/system/os-win32.h | 14 ++++++++------
 meson.build               |  6 +++---
 2 files changed, 11 insertions(+), 9 deletions(-)

