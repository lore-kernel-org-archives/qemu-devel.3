Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E330606A330
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TeINiKUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1DizX8H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xahVD-0003Gm-P6; Mon, 07 Dec 2026 17:48:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xahVB-0003GU-Vp
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:48:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xahVA-00048s-8z
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:48:09 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7LE1Ad1515847
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 22:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=HXEWk5tqxoOUGdFYV21+Th
 1IcV7G6TveZ0nZ6PezPjI=; b=TeINiKUhXTWR9nmmiKspcSaasYzambJq9TTMp+
 xDlGV3lwSYLyC+2WdyWB/VvmOF+K62G4dxjvUt99UtMa9p3D5vNs/FHhvo/tib8J
 Ztu3ym0R9O4NREJxvt/cUabnVtwhmtR1pjOi0GoALkWu0V93tFqnxKbo3zL0+i4s
 Xbhob8zA4nIYGbXr3LGLlq6q1IlLveB9lNgVxQJVbo9a+4G9FSDjGK3nD4xI/1CJ
 c6n/7WYbH9tCwUM13d90RD55MrErIETYWjOPmZGXtBDro/dLNzidbd8exOoNyDkg
 nfQOzGa+FwMUHE/0SWL7/OXca70BCt36i+Tsl+EagJj4YQ5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm89a3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 22:48:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94961511b61so646367685a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 14:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796683685; x=1797288485; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HXEWk5tqxoOUGdFYV21+Th1IcV7G6TveZ0nZ6PezPjI=;
 b=T1DizX8HGrXSrpPIIkRwz0o2g2SOXI0kympW1vV/mISAbnhldysdun2/j7HFFLNdsx
 5uXXNIZHiPa55fvIcY5J0WMR9BVQtZDSPwe3rVlfYApeZ4a8klIhnDZN8JwQetXLszta
 bIktscQXtW+vw+v7ZRS1JmNgA0qOWPDIwZowDECZNU2UBT2Z+M/h4xoaCCMY2q4FEP+R
 fVB7CriNjYlVwLiVZSioaVIBl6uwBZtivFBk9vpE99BVLB7JwbrDHQNQPfqjhZrWeeqb
 Q9QeE42sRJa3O41Eu8AMAahWCW9fgspXH72blcmd45z4PaJhsgmlfAnXL4AoG5qG5fpY
 0MLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796683685; x=1797288485;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HXEWk5tqxoOUGdFYV21+Th1IcV7G6TveZ0nZ6PezPjI=;
 b=xVwScgSbzWXprNHgrFnfQ+VoWO7qkEe68t0jjtnq1p8eXDkGzWjPmojg6NF3j8mlW+
 Eo+1i81tCqqTZOhnJ+B41f1zmUIMM6cuq+I9Rs4cjbUsn0/WIIj+AyjT8W5EHj9zF/xU
 cZSZzL4EsOAGwb0XO4fX2CyzAT7c1GL8W7p/kRL755oP3eT9t7hT7VcjyvWp1G28qcZj
 UfnfKtbxa0MtMSGYtGo3v69FEzECGsxRTmPEEtchQMa2bjFMyOx2ZeTNFYpRfdj6yxyG
 hNcb6aUVFFzbq+p/m/q3iPDFoHAtwdEnoc43s1Pe3foALk7Hta7zyIO1obV8sLw+R7Z7
 whcA==
X-Gm-Message-State: APuU4Z+8IdpYdVxsPBtUsvnPz8JkpMzJ1buBCTwyYwPowbJ8IY+34Ttq
 ii86nr3ZQNpYvmFu4edG8Rud1R1pGReHMi+LBcYq9+OpsuDONJK+XuYMVauV3dhIuOOMus0Uutw
 jqJ6xVtwrtjIpk777QmTpT6WR7BkGq7gB4Jr0HOUFG68EDa9ISmakTVWD0ZWklSKI1rFV
X-Gm-Gg: AZFdTZeu82K7SVNF0WPs1G9MLfgvZlrUQV1xUeJO2IOkOB/aVt7iLTGK9Ltl3Dfkyx3
 31NIgolf2MtsdGgZkYqxLlPyqKRhyPaBKWJYBZDMKjWY3TnZLX/B6VQKfr/VsFwjvOl+2UWrtFR
 kWJVwLXHwp/CP94WXTayBMCvo1Xi5saNOQTThsZVHvG9vhdT979hRT/BxYWydMP6ocqVxDCCWmE
 EGzXC9AW9z3ZohrRPxDhFNyZ9dKI800PFcg4e8QzLoKEmCXM0HsYsyDf4yDw9zkLHuusot6adT/
 HnpmbPwS19mkjJzKIMv5mhuBVDmO3CxR58oS9dsgtj8VLGUw81s2mTOj2HGd5aMsR4tL8QHdrYc
 nv2z5E0AxycBeehpPNKuYOeD9wrAB1VraF2G7yugjmvDZyJK/XdV0z8o1h7U79v9U+3Kt58rheg
 6YZ7qfXYLcaSfSVg==
X-Received: by 2002:a05:620a:45a4:b0:949:6c9f:1a29 with SMTP id
 af79cd13be357-94a8268e77fmr1864734085a.6.1796683685471; 
 Mon, 07 Dec 2026 14:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:45a4:b0:949:6c9f:1a29 with SMTP id
 af79cd13be357-94a8268e77fmr1864731785a.6.1796683685038; 
 Mon, 07 Dec 2026 14:48:05 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06ba1b1bsm21325155e9.1.2026.12.07.14.48.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 14:48:03 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] accel/mshv: Remove duplicated cpu_thread_is_idle assignment
Date: Mon,  7 Dec 2026 23:48:02 +0100
Message-ID: <20261207224802.35731-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b1737a6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=wOB3p-mG_DkL1TuuA2kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX86fgAgwxxNLs
 GLiMfdvib7ufg5lWQqS3WPj5eGI0TatH4GoOJx6PKb2uU+w0Sy1j8g7uFePXgZuupRanj9N0mFA
 Si/bTD6ZxN3EThT/WuCt+vc1E6QeFS8=
X-Proofpoint-GUID: A44L_5rZvabVJ0OdXObl5WKTHUvITM1m
X-Proofpoint-ORIG-GUID: A44L_5rZvabVJ0OdXObl5WKTHUvITM1m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfXwmJSHvbnRxB2
 /EnDue86tkjknR2O7uoUYnCA6ve5ImPDPxRCN2k8fDiviUJyI9c268x0Dd5tQvgdFZK1maqn1X/
 N7LHYoNRi40YITQ0H82ypllDvg1tVXwwS35gzewcvPn7qWhJz20twMZDpycx37lwFjGbm+r7SLn
 ojtv3tbSjXamtrjO0M8z1uE2RUobXoX1coOLWfGZy6DMEWnhE2iYEmW9Y63XFQSeb1zaY0o0/TE
 dLc5ztFpDL6N+2ULSeiKY4+dmwFyE95mFD+1rTkJPdGaLYjJtJQKJ4ubg2g7Fyf2lil4xc2dzMg
 8nN7+IqxbFyIjcpGRyvADsPIZ/c3+PANLWjJr2oLGfyO6F81WgXZ3S3gjTpDbhJ13LgUpm3PFXs
 7LPMsZ3ETHNJ4p27JGQrvWHXusZatj1Zu3kWVmhijFPUdV95GeZO0VnSEoN514xtxRjh5O8gcY3
 BlGU7lXCJGsrsMSFxIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070080
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Commit 662b6c053ec2 ("target/i386/mshv: migrate LAPIC state")
re-assigned cpu_thread_is_idle probably due to rebase mistake.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/mshv/mshv-all.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
index 0aab071457b4..8aae36c13a5d 100644
--- a/accel/mshv/mshv-all.c
+++ b/accel/mshv/mshv-all.c
@@ -1033,7 +1033,6 @@ static void mshv_accel_ops_class_init(ObjectClass *oc, const void *data)
     ops->synchronize_state = mshv_cpu_synchronize;
     ops->synchronize_pre_loadvm = mshv_cpu_synchronize_pre_loadvm;
     ops->cpus_are_resettable = mshv_cpus_are_resettable;
-    ops->cpu_thread_is_idle = mshv_vcpu_thread_is_idle;
     ops->handle_interrupt = generic_handle_interrupt;
 
     ops->update_guest_debug = mshv_update_guest_debug;
-- 
2.55.0


