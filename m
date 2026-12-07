Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFBF606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0R4Cp8a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLSw6ZiS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabgK-0006lA-OM; Mon, 07 Dec 2026 11:35:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabgJ-0006i9-0D
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:35:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabgC-0008Rw-Td
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:35:10 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GV3HD4165623
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 16:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrh
 kMYnpqig=; b=S0R4Cp8aUw5vUjUK+FVl/Jr3qQy/6O5KZc2PokaG6eeWzAUlPhe
 +8uj7h34khbxdcFxAiAGMDQb2qB1TOw4zqcdIzzyClld5CvjC4Bko6PYadx1TQZM
 ezLgHyoJn8pg9ZG16Eb+v9zxBNmG65lMuosDbC1A5/W/XAk2dERfh7HOw6aYyyjO
 pFxLpiVumIQ/vBIpVUZIWFbgtfHaR0dB5VzRIoUuFNwdFoBVP9N3E1/+RPFEjZVf
 QT6z3vDftaAO1McIcoHuZIX/B7FYiNttxmdgq1S1xAwU6jtmAwoWg5NaKgkF76y4
 2ceJpBSbjGFz+5Ss+CTUecuMHtoqFC4nOpA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8y5x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:35:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b40b011aa4so5061908a91.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796661305; x=1797266105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrhkMYnpqig=;
 b=hLSw6ZiSpyuBkV23RBQ+W3tOT0+dum5UntWAv1CAa0yg79+VghA3UEk8yMCIe61ncs
 YxomFGbwI2WHPgUS7BmkRe8hTurDc3jWw6FR3Adm4E6Kp35iBNOu6zE63NClwSEPEa3b
 CSp2mVrubpuGon18utVlLgNrR0Gm/c5/MCfb/KDyvrEBqxSy5GEtr/9VHZDPmMjTJLdg
 gwfCGDgV600arATSW67lem92YwYfow1iSbrYLxhIyP4UtSsGdFGUqxAJvB8PVDkNJCeO
 uul4Y/ldoq6edndAWIdgIs18Ag05fHTBOnwXrNy/ty7a3pjOemTnoCjHPJhx23O/EK+g
 1v5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661305; x=1797266105;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrhkMYnpqig=;
 b=aBRVFuLQXjkGt5FxUb4o0gB1cxUhOKzdjnXF/UOEBBIF3s6mjL4pn9ILl7loAlVYMV
 6+yt+82nBX2FJ6ySRQ24iDxAyqHl5Mds60P1T4uXdLMDI3Lbhh5ccpFJ8773eH6+jJ2i
 ACDUsFbT1KDMSmRbuksul5qQUJFedxrVqiiDHDOzXnD9T8R90E6fFQ3lFZyhPFzuHGrj
 HUzdpesgCBGx/sJxa/sYEdh4PjHdI0SFCTq4zi7Fgkx8G9XgtJucFye7Nfm1tsN1y38q
 6MYeSdqH/Sb6REkT0n9wfOc2oi45S/a9iudLPMEXK3H4RMb6yqpi9m0CVFcEwinJ2HnQ
 +0bw==
X-Gm-Message-State: AB4q+uFuKgcDkq8EtJxZoJcQ5vDG1j4I83DN/l7HyQun5Z1sDoymnLXa
 snltAuN9DZVV/mvFEzSjulVe5W7g1WxTB8Dj43irDxOdR/UyopPDxU4FqGDiyniLYr+kvcvE852
 B6tiOL7Yhkkgu3TLi4ksXPycC4kgrcOopX3SY73CFs/Xk5u7A7BCdDgfOOArLoE6yiQ==
X-Gm-Gg: AZFdTZfLb7BTLUjzi7h2bhNbOPCY4x4TfkOZWCDGs3AoQf0xAkdqnWHoz/8UHtjiPsl
 yOgclg5cWEnrcR7QWrEBKVEbANqiVGA9Bz3cESL93KwEpjqZ1Hedv2QBOeyrly+0VyP/WKw1VEB
 mo6mzsz9gkWHWix/H0M88tIJGQ7R7jK1jIjKTmCMcvC46Ewp1oGFguSd3YDFOvmOT5KTan1CcRk
 yJb/41W02Ns+OhAYXgy3hoFy2Q1O+b4zx83qFrr5rrHIiqiz8fpF4PSL9Fvk79duA/TJFcWfp1x
 GfTDSuv5c25y503kKb/u0ht6oZh6ovtZGbT6y83NWelsRrSuZvexsniIcD2i7y59iA4bUurj5jY
 kzoWx3TLZ0O25l/pm0DJMTQJwt3Nm+J9hl8bSfKlipIN2tEQa+hm1y9jlbFotYbauNu0Jh/wlGc
 rOTUeTxmVuf+IKLh2+2kHTY5f2ulYx1m28Ts8r
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b5e063ee1amr10595851a91.19.1796661304502; 
 Mon, 07 Dec 2026 08:35:04 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b5e063ee1amr10595826a91.19.1796661303976; 
 Mon, 07 Dec 2026 08:35:03 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm2521a91.12.2026.12.07.08.35.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:35:03 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
Date: Mon,  7 Dec 2026 09:34:59 -0700
Message-ID: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 5nk_7kedxbM1crtW2pRQznXgB5COtb6v
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16e039 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=gwETH62DH7IIq0ieRusA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NSBTYWx0ZWRfX+CEhDjsXXY7b
 zyiBfDklvjQXoLrUK6cFNOjWOub2dIrTIMecGhIS+vKFagzA3Qk4NZtrt+O37bCmpX+OFzyBlIP
 yIb+QgJnXqTRFGq+3QnJiwVJx1oONnRSa075uPo9mY2pt4YAGEjnjTrs56TvgA7t+yju0f4maIx
 CGlNArq6aFB/fZ1xPgBak/u+ito3N2MVFeu7+zX+nspE0Nz5ACQo3yCG2NuQsFAyFlyXrnH7W/g
 VNAVnA2FR7D1QvaknuuKFbng2J6ptILs1XEBMe+moinj6uETZyAHq9vumzP53QPeH2Z0c07U4pz
 HHc2V3DkdeNbSZd8g+DqctKpq6v5uOle1nfS4JNBD35ZYvvzkHqRdBflyIhbbICsic2k6XgbXu9
 MXr6Vs5m4dmSAVCHCX7JMCffuTnRJqB6pJzBv3DJtLpeqjN+A6l1Vga6fjKtqcbS/uuQOYApDdB
 2OflCpVzpG+LXSN3m7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NSBTYWx0ZWRfXwY0UUNgdfHJM
 UgISVufoKrtD3+GA4ydkdznO2qRn7jMZW4nKSDZmVMzpa0G73c2VdB1kVQS1FpSXJihFO2my4Lp
 0CwD62bwYVZRs6/BCm+sCV4rKEmu24A=
X-Proofpoint-GUID: 5nk_7kedxbM1crtW2pRQznXgB5COtb6v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070055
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
testing, ship a libc targeting RVA23. Tests statically linked against
it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
some of the RVA23 extensions.

Use the rva23u64 cpu instead.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 tests/tcg/riscv64/meson.build | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 0766f4e3ff0..68157aceec5 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
   'noexec.c': {},
-  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
+  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
   'test-div.c': {},
   'test-fcvtmod.c': {
     'cflags': ['-march=rv64imafdc'],
-    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
+    'qemu_args': ['-cpu', 'rva23u64'],
   },
   'test-noc.S': {
     'cflags': ['-nostdlib'],
-- 
2.53.0


