Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77532606A333
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZnFY35L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jcVFX7oB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03G-0000N7-9w; Tue, 08 Dec 2026 13:36:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03F-0000Mg-6I
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03C-0004vU-Fi
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:32 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7EFi1545827
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zwXc0JNPGVHyHCue5qV/0zxFHwvbP2zUatXOYEd8PEk=; b=CZnFY35L0UohQxaL
 AND03h4xft6GkeDEromkeS0RcDGy8/Vf/XaNc4zmN7r9NLU+CFTGJ4FY8ZB87Lq2
 PNQe3DSWt4WU/X85RJnqqMWbqclc2jpT8NnnMrnG/3u4j/MfL0VOJKvYrJq3Ev+L
 S4NG0iGSDVqWYBPP31W6JnRUns+fgsWur9uCW5WmkVjwSSLs8FbDVjoMKTDd+BLq
 KvXlh0cXRumXSrpHjs3OICwsCEShvA9tJIHPbg0MMiEaDhSsY+xuXE3s6ZU0P6+J
 Uev5O+mw3RXPvHBbZGvZ5/e856/e0A3/qZWAfOu+xNML41lpuwjIE6l07H83dGdY
 kpsaTw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yjdce-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:28 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99e171e35d7so10668241.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754987; x=1797359787; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zwXc0JNPGVHyHCue5qV/0zxFHwvbP2zUatXOYEd8PEk=;
 b=jcVFX7oBjZVhncul9ML3jm8tYxQD/ZxnyE/y5hg10mTIAPWrCzUJS6b1Zxc5k6eGdq
 5UphtrZM3djlJ52ae62In3ZfyKbtICS/efkXRyTWWrHmqDLkXSZGd34dQSC1pCYSY9/X
 9XeT2jNpbUudTRbNkSdM8w87drnNbOTjXNJZ0gAuD7uI3zDQKRl20y7/QZC6W8Ef+laD
 P5386ojWiIrLm/wmkp67EnBJD0Vg5GagD8ZC2ZCruB/CgLU84t4P9IpS1dLVw1zzJmke
 7qeFZeKvhJEgYfHSlYS3xyu/h+2+2AF/hRiwe7hrSj6tTuqBhCL6eZ7HBDOWVB/UQ82/
 1QrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754987; x=1797359787;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zwXc0JNPGVHyHCue5qV/0zxFHwvbP2zUatXOYEd8PEk=;
 b=Zf+8bGyDuFYkK7lTQXT+rKl+pp7msYL4YNc+tDr2fWbyFpMtt/6orfa/ukMr9hkJk2
 SKygFnRlGPwQg5t/432U/djLrr8faNUFJWOkAVeZ9Z2JHoK9j2Mbnf8sD2U/n0d8Ey2c
 0zJMWT4/PCAD7fBnQovUYHUjBdgQM+IdiMZTM0mehgMymJpt5/ISmjZ/P2mLZrOEzRY3
 XPjeS/b8oPhH0Dt6MotKYJQFVpxRh8nG68B6dWYDgs6xJIU5ypL30FevrRlXs/nzyulP
 YPUOHXQdQajnZR9uH4CEAl/PIHMa1uJ53gKGH3ZtfhUWP18rG/ohkSjXNqIcvNCT16Nc
 gMGQ==
X-Gm-Message-State: AB4q+uH9iCNviTZtBxwthUvMPQh3l6V6MOfv3q4OiDqoj371LTyLD6X5
 l/HLIJwgC0S2opzigv6z/k0izsUh9AFrE2uylD9cp27voJOjcbSpVNv6AJnbn49NkkQm6nQWe2S
 3WQcM2O6kSlkVuxApeS0yzMbNEDKvPtygp+OjKR9QUZ2Tu9XfjptBB+3P1LIpW0akmAr2
X-Gm-Gg: AZFdTZcfv7l9jPShBCC3/hPq1Ug3xman9l/kZnDOJS3vGqvgnDP0N8qTYDw9MnPUjaN
 BfH9yAK/4I6za/42xyjZ6H6NbqmxxmB9cjv0iMkGFv1QSdzwBhf9I/TMCgT+pEWmtG/yDkjdkkO
 Qlot69RtwBTqikuGviB+CZIu3X56Sbl0enkfjW0jzBJPUBvrsZ7JlIdg/yoOAbd08QNOzpysDmu
 etJeRmxwqxhcDcm5aUyq6wt/oiN4EIOT3Uwact50CJZdB7iccxBstKFF0lVR138FjJ1zvldwRix
 q2PIYdFWs2yRnNjuBRevrsE1fGf7iBoNQt+mVPzkrV4wj4ZkuXMcZZUKmU0Ia0avdrCX5dx6sEn
 7dVezc4aa6rjJgW6Kr10Zv69X2A2IhNLNSGhB545/XVoZWHiZwjmdLZQEKnccVLppNKWWpCo7zI
 gB0kO86doWsZtwmQ==
X-Received: by 2002:a05:6102:6d0:b0:7b3:6079:1900 with SMTP id
 ada2fe7eead31-7db49036c16mr7340137.37.1796754987152; 
 Tue, 08 Dec 2026 10:36:27 -0800 (PST)
X-Received: by 2002:a05:6102:6d0:b0:7b3:6079:1900 with SMTP id
 ada2fe7eead31-7db49036c16mr7314137.37.1796754986622; 
 Tue, 08 Dec 2026 10:36:26 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm693311f8f.40.2026.12.08.10.36.25
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:26 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 3/9] hw/misc/i2c-echo: Fix quick smbus transfer
Date: Tue,  8 Dec 2026 19:35:57 +0100
Message-ID: <20261208183603.93556-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfXzBq/pNoQZURU
 U8F9398r3HkhBMO5FuR/fy7ulp3+N3rKdnqg1o4G9k4EmuFUIVgeDFsD2XA4h2Tp5GX9mvnM5JR
 xSpm5pcO+cnW1mOwrPcmvbVurpCtDsZf3m7H0BBxRAs84fo6p87tlzHVLfVreWRMgP6OVmTqpF6
 XskQ8rIipOp8Y1dIs5PCRZN0Sn8YWBTan3kXzmq+/Tdc2OJ2JNBUOP8rS9hugGpKzlLbr0ECgv4
 EpOhiGMa3PtJ3FSf7B8TEVdWdy2dX1DaaJhGZ0/kIsBSpzMK0YA0Ygfy1DGR+yM8qlfYEyyNz23
 wmBWBdudsxQPd/yPBbtzJWYUczEwaYI6peNIqRzAV4wJSLOSt53olXNqcyRmiRn6CzwTOZ/VRWK
 1D2jIV7iMRjZvisD+fl4ncP8p+f+TcycP9mUz/YDC2cMkrkhkOcI65Oio1adJwThBZ5kA8YRL0x
 PcyW0nh+/Lmp1oWjEmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX6yHoG2MC6nvb
 Y6o89Pu8eLhREz74qgX92kgrphGEvnDR5dxIktILahpuGDkb7fd+V5r5ZlhA1fGtbvoesvogavP
 /Cp0XqKNB3dOhJcdFNtVP/sD59nk2mY=
X-Proofpoint-GUID: 1PONvSji1mPb0Ta4OmHMhn_LKRiw37kJ
X-Proofpoint-ORIG-GUID: 1PONvSji1mPb0Ta4OmHMhn_LKRiw37kJ
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b184e2c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=aow-egSQAAAA:8 a=EUspDBNiAAAA:8
 a=KAFe_M0Sn6oZjAgX6eYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=gFNbaldVC-z-bsjSTzMo:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaitanya Dhere <dherechaitanya@gmail.com>

Avoid initiating a echo transfer when I2C_FINISH
is received with zero payload bytes. This is
observed during an quick transfer leading to a
interrupt mismatch.

Fix the i2c-echo code to handle both the cases
when payload is zero and otherwise. Add a check
in functional test to validate the change.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4457
Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261203-fix-i2c-echo-bug-v1-1-32dde8137769@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/i2c-echo.c                                    | 10 +++++++---
 tests/functional/arm/test_aspeed_ast2600_buildroot.py |  6 ++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/misc/i2c-echo.c b/hw/misc/i2c-echo.c
index 54d07db6fae5..936a4cc05bb3 100644
--- a/hw/misc/i2c-echo.c
+++ b/hw/misc/i2c-echo.c
@@ -90,9 +90,13 @@ static int i2c_echo_event(I2CSlave *s, enum i2c_event event)
         break;
 
     case I2C_FINISH:
-        state->pos = 0;
-        state->state = I2C_ECHO_STATE_START_SEND;
-        i2c_bus_master(state->bus, state->bh);
+        if (state->pos == 0) {
+            state->state = I2C_ECHO_STATE_IDLE;
+        } else {
+            state->pos = 0;
+            state->state = I2C_ECHO_STATE_START_SEND;
+            i2c_bus_master(state->bus, state->bh);
+        }
 
         trace_i2c_echo_event(DEVICE(s)->canonical_path, "I2C_FINISH");
         break;
diff --git a/tests/functional/arm/test_aspeed_ast2600_buildroot.py b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
index cc5ab9796a5e..5d7ff56738d8 100755
--- a/tests/functional/arm/test_aspeed_ast2600_buildroot.py
+++ b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
@@ -51,6 +51,12 @@ def test_arm_ast2600_evb_buildroot(self):
         year = time.strftime("%Y")
         exec_command_and_wait_for_pattern(self, 'hwclock -f /dev/rtc1', year)
 
+        exec_command_and_wait_for_pattern(self,
+            "i2cdetect -y 3 0x42 0x42 | grep -q '42' && "
+            "printf 'I2C_ECHO_QUICK_%s\\n' OK",
+            "I2C_ECHO_QUICK_OK",
+            "irq handled != irq")
+
         exec_command_and_wait_for_pattern(self,
              'echo slave-24c02 0x1064 > /sys/bus/i2c/devices/i2c-3/new_device',
              'i2c i2c-3: new_device: Instantiated device slave-24c02 at 0x64')
-- 
2.55.0


