Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9A3606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bmp/O17J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NjcIg4jM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsEY-00057Z-5T; Wed, 02 Dec 2026 16:51:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYsET-00056b-Ch
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:51:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYsER-0001v4-R1
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:51:21 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGc011424991
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=SrWGJX4jNjvLWYjobb8eC9
 qYP3ciXiBTdtVf4oVWVQ0=; b=Bmp/O17J0vxYafhqOvyevDlRfLfHjllEEKop8T
 jRUqCQB/NBF9Xk4oq2aNJKfduSXw7ayW3CzxYlhQRCpFsXvZsKVCG1YyJREU+UWS
 /98cPCBGc7koj0M+FLs+zHtIebVALV4EUH/qtJWlskNetML/4yqXv+vhBQUxKZNn
 AO+0nrOP4LmuywfNtruYu0Cr/XIm5SpuVoM0pYFTLf0ANNY3rgBVDCWIb+69Q/AS
 brR+pABFFY+uehgki+Xey0HxiAZQVuU7PrksaTqm7XKcZbsgMSqb9t8ZgQN3JG3G
 c1Dxh6rdWf0/4Tmr+7LyU+YbVpZ5R1AnU5oR+9MYyMebkUwQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp9tjp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:51:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f20addba1so2066470485a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796248277; x=1796853077; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SrWGJX4jNjvLWYjobb8eC9qYP3ciXiBTdtVf4oVWVQ0=;
 b=NjcIg4jMJmIi8/8FbBVfru6BozLTgj4wXFZPiJmk02jJZzH188cXBHx/EUFHkZ4hCX
 a3k9OOz3jfTDTuhq4MCtnGkrJ510TmqDMY7HWz+1IdAlWkw6KAdSweah00oSCUTKCFBx
 qI7it58k3EJjU0ggHxs1O7r/8esux7G+jiSJxNzyNTsP/Iz4Qk9NZRaZWTxpLoEqdiAP
 0r0pBZT1ae6b9/xDNgKnBgP/I8hK+2CWzygYYYo7obADUOPEMu/F4Br00qH8U/umLc/D
 PaQN0Fj6URmxT0A7uQ3YXp+lEm0aNmlqqheFfXMsf8Nka3uXL3nZEMgxUtJGT9WlXmgD
 ZsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796248277; x=1796853077;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SrWGJX4jNjvLWYjobb8eC9qYP3ciXiBTdtVf4oVWVQ0=;
 b=ztFzQzNe/r6cvp2a1i15qaNwe18JZy0CzCbRsmMP+lq8qib+4S1+50OeqCj2d4nEbs
 /3w10dDvOvx2xJFAl9P9Dxm+ayRzYFA2hf7rKfpKvY/oA0Vop2UYZGjRgU/Zm1ouWT3z
 wToY0R9sfut4Glb3XEVGwR+K0gkSxfA4QizvPljT1ppKp6WyjLdPC+/fVbFFNeN5SDl/
 I2RrUlPYaPWhwxK861KD1jJ2m5wR7Yk42J9FCO6h79cmVTCqEvkl6HR331rgio2i8SHO
 JTnQgcFP+ExHBoZyQ2lQ0NnLkJyuZ8DKowr9fWqpe58po5vDKRed7hClw5WONa5/yAb+
 SUgA==
X-Gm-Message-State: APuU4Z/kx6kndfYQRXp7vVpkyPoRFxMp1B98+BrFPNDJ2MZS1Lit6wTT
 pgUgXMMcBQOWcBCaJ6DFhLSX2oGwZsokGPn4VQ3kNhkmsNsPEuHFjI9Be8POLRpuzHVzsp8L0dw
 ZLTeQ1bxyudvfPvF4Q7TtnLi60n1IHML6hfPMHz0DkeYovGq+zd24rakvyqC+TTfdQg==
X-Gm-Gg: AZFdTZf2Dk57Sa9N19gkK5xzXOAj+VvC70ws4n06Mvap1BNq6ytR7SNqISs9ESAEf1Y
 Q0NagIbPVsnETedzxqDq4jCPl2izks0hkRurXPfiX34Wxy5rgGSmNfswYoDUrQ2IPRK5uigJ0RY
 xx7WaResLIYIKg0e/oXXunZalpk6HA71w5gmPHauAhLe1FBXhH4ZcMIR3P9037PgfS4Ui0bE45s
 M4ZZ9ZBHH/+9BaU8DUd/eX8XFX3+DGdQ7WQKd+Vcq9fMlRAuV2NdimcE+6ojHqZ9BbR8fIuxMdr
 DTWCY4JoyJDxRR1mSVaujVv79qUp8VoY6VT+jja19CHpezSx+AMjubc5Hf2pPJdM/svkhqdUhZG
 gzeSVN7Iq9uKcvn8xpSMu30fCP7QfkGsbS77Z4Ez7WhGr/kIVA5X6M6oLscsyqCpHLnyWXNGGo2
 GVPZfn3+MtLfQATg==
X-Received: by 2002:a05:620a:a807:b0:949:caf1:ff98 with SMTP id
 af79cd13be357-949caf242a5mr6007769585a.28.1796248276486; 
 Wed, 02 Dec 2026 13:51:16 -0800 (PST)
X-Received: by 2002:a05:620a:a807:b0:949:caf1:ff98 with SMTP id
 af79cd13be357-949caf242a5mr6007767185a.28.1796248275856; 
 Wed, 02 Dec 2026 13:51:15 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm76475775f8f.56.2026.12.02.13.51.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 13:51:14 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH RISU] risu: Handle short reads when replaying a trace from
 stdin
Date: Wed,  2 Dec 2026 22:51:13 +0100
Message-ID: <20261202215113.44179-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NyBTYWx0ZWRfX3yFx5guhf3/H
 4bAZ9Vfj2Dwdr7L01pYJQMhP3SemNM6uOTJpmxXHkdi8By9UkbM9hzLuW3K0T5gFp9GSlUteWrB
 Ap5Ym3aFJU/qv8ppsG67r2FNaRWGdrw=
X-Proofpoint-GUID: jnKSiyMBEP_fms8uERuf6YnYdsugxvak
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1092d5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=bRRs37joBVk_dw52dZsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: jnKSiyMBEP_fms8uERuf6YnYdsugxvak
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NyBTYWx0ZWRfXzSWwr+WKqqiW
 YIFUgyE5qENWPh+wKr1wmC0c7q4y9Cfy518mBsSdwNZ8hX5kA+r0rm1V6NwUOvmSjcLubhNfIPB
 CfIae31jRx9+eBxTG60G/bKkfnRfKXZ9i/R4RaMkEHVi7xIbUR/4z0taJTnd2dVoe9PQqf1UUkw
 j4yWCu82iP/lfWGgmU+Lue3tZJ1KxDPsQZCvReaNIXI3MUV6x9Udpiqsvw5JoobafqlL/AqRcqh
 6QlMWve/PDiVkksAY/W7b7GtVkPQVx/o2TzDCod0G3iDnvyPvR83sEwQzJLfCflFjkfmutp6MDG
 tk/uDqTfOBERUtSwLbdKNiVewVh3UhzhPFM9kBWaTaxdnUE3Q6Qr+vPDnzll/HYFRrk83V7igYS
 hAxoHfF/zxHH8CZ5JwGPY9R0KIDND2jxXdMR3pOeqLv3sD8f79tvQJ0QFVIeRe8VjEJ+tGBAukh
 0BK08CNuh/bUWrXOsvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020087
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

With "-t -" the trace is read from a pipe, where read() may return
fewer bytes than requested, which was reported as an I/O error.
Loop until the whole record is read, retrying on EINTR.

Without zlib this is how a compressed trace has to be replayed:

  $ gunzip -c trace.gz | risu -t - image.bin

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 risu.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/risu.c b/risu.c
index c28b4a5..ba307f4 100644
--- a/risu.c
+++ b/risu.c
@@ -68,7 +68,21 @@ static RisuResult read_buffer(void *ptr, size_t bytes)
 #ifdef HAVE_ZLIB
     if (comm_fd == STDIN_FILENO) {
 #endif
-        res = read(comm_fd, ptr, bytes);
+        /* A pipe can return short reads: loop until we have it all. */
+        char *p = ptr;
+
+        res = 0;
+        while (res < bytes) {
+            ssize_t r = read(comm_fd, p + res, bytes - res);
+
+            if (r < 0 && errno == EINTR) {
+                continue;
+            }
+            if (r <= 0) {
+                break;
+            }
+            res += r;
+        }
 #ifdef HAVE_ZLIB
     } else {
         res = gzread(gz_trace_file, ptr, bytes);
-- 
2.55.0


