Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C086C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Thp6bDTs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LLYSLIp7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxFP-0000Uu-5s; Tue, 08 Dec 2026 10:36:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxFK-0000Ru-J1
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:36:52 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxFI-0005mr-J4
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:36:49 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjudZ3386279
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nt2X7kWGPoMLQ7JYauZZ13FlmHkRhQNOdi1KQi0PoJg=; b=Thp6bDTswnn5rDtz
 NSqweqFIQ6HeXG0zlSZbJ66pFTCKfFgr9p+f8HqsFWde4whsIbtAvIY7cpQOG8nR
 BYoT2/QiTQdfiGnuPCFznThaNFleYmEbMcm284WKLKmoCUk7BGakLQE1d1fmx/2M
 A9UKWl1r4WiRO1lc+yMCTt0T929mpiwadoKoUVEQVr1w0kQ+S+9ozRxJJHKrSDNW
 0WLJEXxIrwhNsmQX45ccroVwcx/lHOMvw1FE26UCW5nnCbGS6AYZGEzZWHhR4HcG
 1MjvHN0M4RZ0t+7/hTJtHEiyuDJmhViIfO8YVbopIEE30UxUa3Q+Q5B5mezrA0G8
 eFIeAg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv69mk6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:36:47 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db153cacb6so1181462137.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796744206; x=1797349006; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nt2X7kWGPoMLQ7JYauZZ13FlmHkRhQNOdi1KQi0PoJg=;
 b=LLYSLIp76NkxKuwQRRXRYjLV1Rww0mQx0VMev+7n+J5WSlQuwQ7Md1js7QlAPr58A9
 CwCEnrYh/gUbgFS0jD2suRboQehHMPqgz6CMzkUdBsx2HN5dBbkm66drRShgxP8DDBIZ
 /4PFnc342t6GqCsEIjQiwfg0WRSa/lq9PtOMDIW92l5yiuBhQ0cLYFpUq0Wa1yniDqNv
 NImjRmcJVjE1rMBRQGmJAQDeqIPOAm+MtrgrO1sMyAfxiRXGhrw80aKN9QkUrXK8fTLp
 mC628fRMmNCKYEKyemcOWGVi0vRAxdUAdzCJ9UG7SDASH4TZs/Y/v6mUnCNRXgN7O/L3
 /2cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744206; x=1797349006;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nt2X7kWGPoMLQ7JYauZZ13FlmHkRhQNOdi1KQi0PoJg=;
 b=tmGgn1xr6LWMA1MFL+JjybjSuoCxa/qNFmTB17Yc15dktG+VHgxWpbcsgY22UQCFMe
 OKHFtqWvFxYYIIPJcbeLWPUEU8C+vweUr96xEECPxvke61Hvpat0hVZtXNK1FfVt6gMp
 Rzr/t6DF2QttRGSWtjMLrCgomVI6lG1bYjkuN0JXf3Tijbi9mOUGmD59uGEovYLhHI1v
 ZM7utq96wVg54wUNkvWo3lKQ3+nh35L0V8hn+v9qy20NGybuSsMwyyWAWLTUr50AGl/c
 me9dRtejjpiiNWWEqF/x5fco3Pw6UrLgU42Pphi/dvib/iQ18Jb8C5S1N8Ab3K9agwyo
 jGGg==
X-Gm-Message-State: AB4q+uHQbUGmxEJ79V/vb3/yFg7HhuXjvTTKGCmobwqhUqZW2uzdF9l1
 QrPPi6sB8ae0in3lp7cmuR3XmaX4W2q0Mq06smQpFXIP6Rn24W4bNLfNI0kNKMIt1U57ZDmmpV5
 BbUJfXL26FUiKg6x+7+rwY4rqqbf1qHsKJdxG2MmhFAuzz+7CarByo3XELufoYo7csx1w
X-Gm-Gg: AZFdTZefRXgYSobP9qt7Mno8/8DJbngtxEbPkPPzdfKl+1ERJfMYWCyJwNs1oyJ3MoC
 U4UxuWOfN/JlQ7UwFlkZeSNYNaRPBvcUcMF7lF7o/HhgBBQ5GetRFVEYTAyqSg1WShb1LdqcceK
 ejPWN9SzinQBuL3Hs7h/jpbwm6yW4xx0ZnKQhTzCCvzY2PxxHmnIni+5EVNUgqxgLDnv950N64C
 W/ChhWVqou2h7Xzq4uv9fDYpG9FAifjVpwTHs7WFWg9QIWh+8SrCN4FLBKEtFyDW0Oy247ys5hU
 YjTXbUR22DNZ1XgUTcck0pzQDsnRDGNKsa+9y/eFg4x49Jj7RJBm8VUeFrRjsNIK70sE+CX2ggz
 eI4eMbnVbqjM1boOFghTtIUBAJYd0ja4wjayXFGkvhE0jkA1JhvKYd1FMU1ciYam4Uwab8G1dmM
 2McNPqQ0j8kUksbw==
X-Received: by 2002:a05:6102:510d:b0:7db:1584:498b with SMTP id
 ada2fe7eead31-7db15844db4mr7166779137.34.1796744206220; 
 Tue, 08 Dec 2026 07:36:46 -0800 (PST)
X-Received: by 2002:a05:6102:510d:b0:7db:1584:498b with SMTP id
 ada2fe7eead31-7db15844db4mr7166763137.34.1796744205779; 
 Tue, 08 Dec 2026 07:36:45 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2e8886eb1sm25657285f8f.1.2026.12.08.07.36.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 07:36:45 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 3/3] net: Check EAGAIN instead of EWOULDBLOCK in
 net_socket_send()
Date: Tue,  8 Dec 2026 16:35:39 +0100
Message-ID: <20261208153541.89661-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208153541.89661-1-philmd@oss.qualcomm.com>
References: <20261208153541.89661-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: P8w1fES0JI0kJcs6aP0A9dn9euVXFBxT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXxNKMfewdgtm9
 fD8+tg6oMtBP64lL2nyIXncPe4BFHWGGOfQ6bHYLdqOfMyij7f/Ffkbu7UgW2CxM9I81VOA8AYF
 R4fwDhMbYfzbkyCiJ5Jv5MqmXHrCGAU=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b18240f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2I2n0EpBhABFGTY0Fz8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXxi2naomcv/KY
 ZcliHOECHzf3OMco6VeDuFB3XrEoOwqqGN/oXdi5J0dicX4cSmP3tPc1fTrg3Xni+etf6oKDgit
 V1Og3yLHJEubsqWtWNSsG1BTh/OoXdPTUolw8pRbhyi0GFKboawPRCZKW/UEn0+2NpC0dXNMJKu
 5hBzCwAMwfexcYBnLqdI6j5Aia5xDuntDKUjDpIOBrUDHgw8NPqWpbE0XMbusKsGdgrhlP3HTJi
 06OmHgh0wfUZwCfpPpXiTww1IJ1Jv+45cZLb8hTDgvkfyDyvPTohb6ADlJuF9avJ9cwLxyuTKTC
 yotvoNRACeo2oNL+zE6maTMoDtfp19/oozh8agCDPO2VbKlesixAy6qEh9h3WhsVjNms2GOCxZ/
 XzKrnT4h2L1clhsAfP97civVu5W1Zrx7YCtI7mAOf9ALCaQ3Kle87C46w7CELIpbG5iZXR8wBDQ
 iSAr+T2VcyY45v1N3Xg==
X-Proofpoint-GUID: P8w1fES0JI0kJcs6aP0A9dn9euVXFBxT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080055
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

On Win32, WSAEWOULDBLOCK is mapped to EAGAIN, so the EWOULDBLOCK
test fails on a would-block recv() and the connection is closed.
Check EAGAIN instead. POSIX is unchanged, as the two values are equal.

Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 net/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/socket.c b/net/socket.c
index eb0fc4e404b1..fb449eca5338 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -162,7 +162,7 @@ static void net_socket_send(void *opaque)
 
     size = recv(s->fd, buf1, sizeof(buf1), 0);
     if (size < 0) {
-        if (errno != EWOULDBLOCK) {
+        if (errno != EAGAIN) {
             goto eoc;
         }
         return;
-- 
2.55.0


