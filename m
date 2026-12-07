Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287E9606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kx4+OfSs;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AmTCQxbO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xahRh-0002K3-5K; Mon, 07 Dec 2026 17:44:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xahRe-0002Ju-JP
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:44:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xahRc-0002dM-4a
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:44:30 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7M2f3V3946962
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 22:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=U8k+sQHF25Hbf6woHw8LGa
 3RouqnmqQO0nnskhdc1uQ=; b=Kx4+OfSs0baFu/zeqFyTqy/zvGz++Fe2Aq/WoL
 0Xi8F7ua7M8DD2P06aROV9H4wiMztrOlOFDPssMT7J45slHrVBfpguJkQg4dpSBI
 F5SukEc4WGFXvysDEYGqx1u35Ppeqi1TC1c9KHvwXjrYpSEk0GM8llKj31wZtKWl
 ZzY11fuDrTENbdzVblmBPUqbVeNpX6Ah5ztLi7ZLtMqqzkmnyP9WcKzPd0WovyKl
 fV5/Oy1mK/Hyl1eK5Yqil2vdDf1ZLgade74DxYZUSTu99XWNuuxc8g0TqBvXTj9m
 mtfTy8sj1UZZSf8X7o68EW3mKT7zVaTZZOlsk9DG3ApRHfeQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fg3ww-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 22:44:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f32050e72so1110125685a.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 14:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796683465; x=1797288265; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U8k+sQHF25Hbf6woHw8LGa3RouqnmqQO0nnskhdc1uQ=;
 b=AmTCQxbOQrUy/VEkvFvsTWdZj85OaOwujOnl+1TmPksVGPGkkPdHGFlmpWDa5U/vEe
 OsE5bMOjHIJ38dfrO4M2zniXB+qf+WSZWx5ChEQiiGR8kVuZz7MtBZBUGjLaCNsp72L6
 iCycFUnUPEY4bCULSWNLRwnNS+5A5vcppdq+k+Yd0AjtygO65LlBsk6bNqUjl2E269yF
 BHkSH/nuNkV3ouBXg6m70TbCKPaxBpCr8ez3ZvR3bJkotG05l3mvQnXK8kU6IxHltolz
 CvQ3pyeDpbfJeh7OKIKKQ6AswZsj99Dvb4iCTQMsIJqm875rASsPsQlC5Mh7UuqaJ3YH
 0ObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796683465; x=1797288265;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U8k+sQHF25Hbf6woHw8LGa3RouqnmqQO0nnskhdc1uQ=;
 b=AdfeeTjDn/dEu715RaNdUmaNBny2Zbf7xDaJkrYPp63o24ordRWPBG/XFd+h62QayA
 XqHXHZwNUtVVEUkQ4YStB+CRs12Uad49dA4R75JUvEDJdsXiQkNBqwbmZLq4ceTlBbL9
 57iYbMWLYdS8L/sd77F98tpqOfWF/KmTyXwiR8ZIZSg2t+P05xUVsCJpXResqCfckzQz
 GTScq2lL1ONeRuZx/bnEe1Q10C4AXjKOteuIa6DiivToCyeZpHnEAEdb1qbPX2rsAOWJ
 jE65Kn+R/Vk7x/RqyMam65vzqWQN/SOqszKLQUTE+cGhp3ckOT4dJzBnMaQbivka3ahx
 t7Yg==
X-Gm-Message-State: APuU4Z+9ouTsGnCqZqVULZk7BzKgFBaKBnJoD5bbBK7sU+db+uCF6dRL
 uKnnU/inqUVp5zX/a0ibOi+h00MiTw+Bmn3FrQMkshDKc7YJXPqbGW4k7UqtKZc5jhfMcpP5sYa
 oTdpS9VUFpvJ1z8vQ2Wofm2FaYMLyEVphMfcsOzot7uVjIjkQIEIH1xqsbYs3V30TfwNv
X-Gm-Gg: AZFdTZdX0B1M9zeJFbHgg+o5vXuqcazNOfOttMLbZQmysCqfBgUm5No0L4nk0HTjRgQ
 SYn6ikYfH5a9ZPsaEDHscPvWAQcPC87fUPrJP55Kqvkg+TozBfwFod7wvFzIhGZcebWnv4S/Xhi
 8oMP9OUiI5X1Rsbq8kiIrx+qcc/jk0ZddrWkOLxZVvowWINIZpFz2XEZgtyZ+Y7gjMA/I4hLD87
 3LgSfUDB+YPFNWTlG7EYW1yZQrZG5IHNADsBO4bZyvfKTXCmSy9j1vw7fLchZ+8ct1A7TlHCUl3
 PKDDgvIRgW0tH0I53i9rEfo3WmHMkENxc8VkEj0TbXMDWI5MhG9wH1WiNnmxlGndRfPa01saKI1
 6tBz5Svx2AElx6CGz81CAlKchsAq3Cf6SrgVkxjkB+/+u6EoFwGvKWvjey4WRK/YkF2VVBO5dcN
 V2R9jFcL9chz9Z1g==
X-Received: by 2002:a05:620a:6491:b0:93e:dc30:6acc with SMTP id
 af79cd13be357-94a826b7011mr1680407685a.11.1796683464625; 
 Mon, 07 Dec 2026 14:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93e:dc30:6acc with SMTP id
 af79cd13be357-94a826b7011mr1680405185a.11.1796683463904; 
 Mon, 07 Dec 2026 14:44:23 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5206bsm19129855e9.13.2026.12.07.14.44.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 14:44:23 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] accel/mshv: Return -errno when vCPU creation fails
Date: Mon,  7 Dec 2026 23:44:21 +0100
Message-ID: <20261207224421.35493-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: PCY3oLgzr4uFBAegS7QOzgXR8VRzRbmn
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1736c9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Qo1f-W-duQGI9mpReIoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX0t/Q6cKOMZtB
 q2oC3OpQE03y+6YtvdMDtjXku0ALqOwfFcnC73kwwqkMNfu1mNS5gbYnmJjrw9oUMr7wLagiJrM
 sS40M8XlVBDyKm9UEA24oV97yzbAUuA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfXxvVs3W77s4+E
 mZXQEFyYEzT+UuV+X0WiiIhVHfeIUWhmK2io+qnnwm8imlDFK8Sf20in/+HrqOE1183evs13Q7a
 dgrHvxrT2iM9gTYwwla3yeZjc6tc1yl64jc9jkM0GhiHAvZiD6jxIlXiG+qHB/6x3OgktmbGHl8
 gggvaIQkGbpvN0fU89r2zODlh6G98hWQ953Isg9EiHAEjYpXPitHYbmzZdwWARbC5IjEzjWeoa6
 Dd8lRjlLHdk3KPwYxla8SmfJAgYUOP4Ck6uebwOpXWUTb7ihUH3XQKqtMSippuLjX8d1/Fd1HDH
 LUwOYhCmrz//4umzBCmFY+/IpUNs8s4060CIcIswyf0QBdlXrunr5xWRu9tbQepY8AXTJWKW6tb
 iA9NcDdsSUY9fNqKusAoZ0fVGcV0ppOnfespLM17b70xisQItT1SPDEqME08tWdIhHd0jFH11vz
 YTjG9Peq2W6esbHlfsQ==
X-Proofpoint-ORIG-GUID: PCY3oLgzr4uFBAegS7QOzgXR8VRzRbmn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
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

Propagate the MSHV_CREATE_VP ioctl error from mshv_create_vcpu()
through mshv_init_vcpu() instead of returning -1.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/mshv/mshv-all.c       | 2 +-
 target/i386/mshv/mshv-cpu.c | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
index cd5b5d186313..0aab071457b4 100644
--- a/accel/mshv/mshv-all.c
+++ b/accel/mshv/mshv-all.c
@@ -513,7 +513,7 @@ static int mshv_init_vcpu(CPUState *cpu)
 
     ret = mshv_create_vcpu(vm_fd, vp_index, &cpu->accel->cpufd);
     if (ret < 0) {
-        return -1;
+        return ret;
     }
 
     mshv_arch_init_vcpu(cpu);
diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
index c145bbc447b3..9f1b9a053ee3 100644
--- a/target/i386/mshv/mshv-cpu.c
+++ b/target/i386/mshv/mshv-cpu.c
@@ -2239,8 +2239,9 @@ int mshv_create_vcpu(int vm_fd, uint8_t vp_index, int *cpu_fd)
     };
     ret = ioctl(vm_fd, MSHV_CREATE_VP, &vp_arg);
     if (ret < 0) {
-        error_report("failed to create mshv vcpu: %s", strerror(errno));
-        return -1;
+        ret = -errno;
+        error_report("failed to create mshv vcpu: %s", strerror(-ret));
+        return ret;
     }
 
     *cpu_fd = ret;
-- 
2.55.0


