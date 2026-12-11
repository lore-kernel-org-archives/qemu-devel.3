Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035DC606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljJRkG/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TMjxpway
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5EU-0005Bq-NY; Fri, 11 Dec 2026 13:20:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc5ES-0005B3-Nk
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:20:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc5EQ-0004Pw-Ow
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:20:36 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGubxu1221676
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:20:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=serEfplc33RvNGA+10p2iy
 pBxXkchYD3JxkzoMO1EwU=; b=ljJRkG/abL0b0KXWEaP4UgCkKTLi0pAnsqURFH
 N/3RI1/Czih29z3rlaQsxUD6qcL2PpXj7WUOzEQ+KXXKZ9zZlfRkNg7jdCQnnzgi
 buaQK6SJuRBzA6x5I0FX44yogmlWfEDINQHkObh23R6STxRrksRmZ452ZdTaRlIs
 eP75UK0D+uJFuhuTay30zEet6OZQl0IFKxy1Zsc3qlgs+lHXK6Sh9woJTcZPXKnu
 n5utLGJzvJFyK7dG/tauW9cTdhy0J7/R+uyLqDLKUV+5nkHUj7x+tP0whj6F0ZPU
 4bxAvhnqSvuYa6k/CB4nao880MAHw968uRADfyb4lWljS2XQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8jpd4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:20:32 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7db179783f3so1114096137.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797013232; x=1797618032; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=serEfplc33RvNGA+10p2iypBxXkchYD3JxkzoMO1EwU=;
 b=TMjxpwayY9esmK26lFp0K4yYHBX5qszTByoyACWHzQUOzWHWUf2EXPQRFnzMQZcCa7
 9EcHtSr5xrRef7tmr3fg9ab8p6dzF1nXzRGR5Hplu3wK94yO5E4Tvdt+sHzOfZp7MzQP
 jddfYW2AqL/nTLqSJWBC3/E1UOsk6YIGyLkH4iW8M9Yowcl0LUNxW/uyYlU4aKI1LSfn
 wRqkJ3bzmAdvI2D+PkzIJ4XbwV8efmlykNthsFn8l952K47j2rGeS9k2nXMsEXL4g2G4
 syA2VuecK8MLztg0hu18b20n8AtG7XTBLLcyepQ52M1SO9djEQb77J+CkpjS3obnnl/n
 ut+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013232; x=1797618032;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=serEfplc33RvNGA+10p2iypBxXkchYD3JxkzoMO1EwU=;
 b=GY3s+vhh6MfMzrMhl5niHmRMDzBxIGT5SSw2KhhDgipDpv7xCCUr4qUfvEi68ePZv4
 fnqicl+PALmMRANEQ0J1IDPewpyRs2lUoh+KeV8T//Zn7+yIdk0x9bSkcEaxS+3d7RCA
 rG0orWQabS/p8tYHrgojPUKdzSKzx6gKaYd2MAVj6K8ivtKGXiYvWQrZsLiaB/Leb97h
 Eht//lLu1le/BG5GXVEOVlo0VbzMGNBPKgmlWHWcU6QE91b/yqq46SyP+fp+B6bIqKoi
 OFQd2tPEHRBiUTHKiCtErSjyyQRrjPxiWzQ4bntjhtxfqS1Mhsf3eNXSzX4Z9Od85arn
 cEAQ==
X-Gm-Message-State: AB4q+uG+xcMEa9S46JBbDXqeBOiOD11Ph72D/QDKZysZEw4QKqc9RioD
 h49ZJ08gH7gsOcza28eBOk10N7UmUs0qu4GD17CcXTB/XES+/EhC+Hz/RVBtSN9rQwD//wSahQS
 x5G1Sw+0B0jKhEKXzJhdT5M+OM+CklxUd6hN5oaygjrFHmHi+bQHpeLWNWf5LOtmmyw==
X-Gm-Gg: AZFdTZfKQ5FSJBw71alB3Xc42/OSrWRESRKu2pF8SGFXVfajieZUt0khD9nMd3LreIu
 mf3qo/Kne9THmlkiDb9E7xH9Y2Q3bE7FSMSZEn6xp4PAn2JYyAja88/uWx1Scy31X+TPN6p9Q07
 BjDL7R4zcEWg5cUWFoexL1UGaNY/DQf0epB9CVM6nvubrI1PFety+yXLnpR4WQX3IdqLyw9iKDz
 sCiYjDhIzRV8xni3LlruBNBUgtI/lyEU3TGR6CbQ8B7/fHnOanSassJPjxr+tQJ5MdZOqUmQrvA
 hcFJagQ7HKSHG47095JOQgwF1iM2Y5JnZohwJfkDC7uogJyi0hyZaOOFZnsYBnwXpM0QJ3V5/48
 cEzfufmP468JUKzFCfM1ljHVKmvlZSCdedyNVMnclqsIgEn+bz7vqzQvb3hDFW0GnN4gTztKB9h
 5Gu4GqttNz9girMDS/tSCL2lLA
X-Received: by 2002:a05:6102:5241:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db7330544cmr2944181137.21.1797013231631; 
 Fri, 11 Dec 2026 10:20:31 -0800 (PST)
X-Received: by 2002:a05:6102:5241:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db7330544cmr2944152137.21.1797013231077; 
 Fri, 11 Dec 2026 10:20:31 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3430ba3eesm6773803f8f.59.2026.12.11.10.20.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 10:20:30 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Anton Johansson <anjo@rev.ng>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH] accel/tcg: Swap victim TLB full entries under the TLB lock
Date: Fri, 11 Dec 2026 19:20:28 +0100
Message-ID: <20261211182028.80979-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfXzOaTdmds4U2k
 EgOwphRDWta6NnBkLx6ULogyLmEFMbTrB6Pa31uhESn6xNJLZAdmmQRX1oXC51L6ow75WfZCOYA
 GFn3dYUsYvrR2HjEJPENFUOZXv3qBoP6eni/EvYtEf3h17dQGRHeGUhXCG8KB1W3NyOkUQAHsFO
 zD8u/U9EEYD/KUwgeGafyHXzn559bor1FA+7/ZDISf0grJimBWLOhc2WuNAHycISrB83ShABl4H
 1Ed4IqMO2F+5zFLUNSV6T/MI4akAlWWhD2zfgRBAIsASoGUIDvazno4ZNHp4dihHcq3HtG8IGYC
 rOb20LH7zkNhbxM49Wx36Rr2HKcRuKbnz2WfsnHrpJn/bdkSjsYSBCuM1P1TkeW0UQZaK4XRXhM
 LtIhZDifees5dn+1oT8DcEuZE6iRnsztGRII0xUCExigPkHfw2uPPzX922nnidOBAdPFyIobv6g
 jtTT7ranPcVZKHBudOA==
X-Proofpoint-ORIG-GUID: mF9QpylqLZ0o12UqKxdgMsCFmJOro6yw
X-Proofpoint-GUID: mF9QpylqLZ0o12UqKxdgMsCFmJOro6yw
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c3ef0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=CzEuBsj5hn7RZXnCeMQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfXxX3FbftM0nfi
 AyYLFw6C5vATYPips2q7X5whD1a9+WiYoNvUAm848DZcsMANsl8E+A02dWsjAQwlgLLTKnBRmOl
 rWfj2+EpL1SB0VV5ljE0Jl+74XqvevE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110072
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

victim_tlb_hit() swaps the CPUTLBEntry pair under tlb_c.lock,
but swaps the matching CPUTLBEntryFull pair after dropping it.

tlb_reset_dirty() reads full->slow_flags under that lock,
so it can see a mismatched or half-copied entry and miss
TLB_NOTDIRTY, letting writes escape dirty tracking.

Swap both pairs inside the critical section.

Found with ThreadSanitizer.

Cc: qemu-stable@nongnu.org
AI-used-for: code (race analysis)
Fixes: f05d251906a3 ("accel/tcg: Rebuild full flags in tlb_reset_dirty_range_locked")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/cputlb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df8e..8f5f834a87d8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1283,12 +1283,13 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
             copy_tlb_helper_locked(&tmptlb, tlb);
             copy_tlb_helper_locked(tlb, vtlb);
             copy_tlb_helper_locked(vtlb, &tmptlb);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
             CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
             CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
             CPUTLBEntryFull tmpf;
             tmpf = *f1; *f1 = *f2; *f2 = tmpf;
+            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
             return true;
         }
     }
-- 
2.55.0


