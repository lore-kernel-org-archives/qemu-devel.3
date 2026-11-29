Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C58606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/a+Hic7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoNuSBP2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiV2-00076r-Jk; Sun, 29 Nov 2026 12:15:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUm-00074Y-44
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUj-0004J7-2B
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:23 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ATALvLn1048310
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 df9cfNlMnw9ZDxfjVVxBY5p2J1NYnj6lKTgD1lzptuI=; b=l/a+Hic7evCCxZQ5
 12d5ML0Lp8N03WGjLWD0WQg77U+Go7VfB+b2JrZGzA6y1nYBbkAyW/l1slOYJwXj
 9xQ2zoQLSjyaBNegcwyGyGKmcwfSu70quHNbHXTxrZSK8swf7Wi7KOE0U6b2UeiD
 R6CcvMEnjc2ZtNRYj6YsWPqpso3gRvyalf9f8TGkmPMkTPHRa3zjLAsA+D6R6pL2
 lIaoq+AytI5nMcfpJ7UQRwEEMNoQcBZxLLg1VZtIWZbnrCqAbOcfw5xZNJJ48Eqb
 J+3ebYaxIBoYWNg6AeG4R7/E85M1565Vkrxm1XWDq5mfy2l+qfOd+aW9i9EUzuNK
 mAGMKg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2uj04-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386b8624cf7so2096409eec.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795972514; x=1796577314; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=df9cfNlMnw9ZDxfjVVxBY5p2J1NYnj6lKTgD1lzptuI=;
 b=MoNuSBP2170mahMQr025g5oGYeifg7MTZoHJ7hDKBFwTCF+0O3Y+Z+Cb5dr8CQVU2R
 Cd4qba2nWeTWLDa4LxjX5u0kHp9bLWWpijWPgbfmdlFn3vyxeIqGvr6gCR//s+zQFJwN
 Fx4wWSIGK9fEiiJ/+D9WOypWJw8X3JfTY7ShQSj3L5BgEChUM1WGcPcXbYfEbbB6Yov9
 PQqxZIHnj27hTjN8hKIwfGB0IxH0P1bTCoPfJKHqURwo2B1se8TvkVrH17fmoUfdpW3P
 c7mgYLBoWKBhu18CCg6KuIYp5ozdlJSkYxzcJzVN6u3Y1FwHWJdDlxJt9lSlC27nORca
 fRVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972514; x=1796577314;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=df9cfNlMnw9ZDxfjVVxBY5p2J1NYnj6lKTgD1lzptuI=;
 b=TgXTYl1uW7hLjLs7WVepWxkyvDnjC1EB/li/HBc37phM2jQoautrfl4DPh9wde8Pl6
 rsvwYEGorxYAAo9ueSAqHWU1dnPEbPzbtjY1FcWJr0+lCvL62d0+Cf3pjeYHkCbhLTIQ
 Hh2rE6MBHgVfUalrzUf7LTvXHEYUX7QQQoW44JYdSdzzJOw9zsoRWzXpiDjba81/dVUU
 cL2sz1jI9e1rCKcQwWI/sjroCXLZPnwpDLc5RN6XVnuQapMcFxvY0pZ0RCVHwvtLy1E1
 5u1Mbr00/OuFBZ5lTVWskUQiJN5vjdKev83G/i9vAps32Ek46vgelWMqSN0Gh1wbianI
 8wjA==
X-Gm-Message-State: APuU4Z8MJlBpvD6cYdBZ+5oWAa8xPPNHAzsF9P4UPMmsXTuotvj6dBai
 ftgwUQpuK8BGa7AxIvZy2xCa3dpEVEPNDPxBKvQfQCMOrq4PoTJu1zFFrbOMrLIoyd4ouQ24Y9R
 xkMswcP6lGo2wRhd6SNGBjWqDcsbmn5azsgu5w6ehW4uzLOp7UYQVN+j4hmFSu1NuXQ==
X-Gm-Gg: AZFdTZfm0zdaE7Zby7DxG9KEETB6hfZQiCEZj2WCKFNDSYke0hRYKA+hpccbIsApAmi
 gRdaUiP0w8K1TN6EtPP3yXdpGDv/pWSDqx7hTmkS9/KOLh5zF+ZKsVi5nb+or3jGngSqohBjqkI
 R2xLdixm2bFrmFLqD6MZBVldEp/7BuiXDjWoDG49qRAUm1GIdat//z9o7jOCFxxfewx2+NbgpRC
 PKUeCyRRl6Jfmcg92NTBvyS21XD4C7gAfL2i4oh2cR7fzS85erY5PsG+wN5yUyI72AAGLVby+db
 HhDW89BeTYGAdcmXVwSZnZbCHYVSSc8QDteAPV6+pZIXudsL9a4t8+P3YRiv6QGzVpjH1NALNet
 e69jiZ/y6cYfI0qX0NYlJOAhCBw1wylaj5sfUBWcK/8UCkM0oU0N6MeIwQt+STaH41ErFHhoKly
 5JDNo9g7/pQ6CjY5zE3wJuQQ==
X-Received: by 2002:a05:7300:d10e:b0:36f:a72d:29f with SMTP id
 5a478bee46e88-38570152da4mr32378776eec.34.1795972513507; 
 Sun, 29 Nov 2026 09:15:13 -0800 (PST)
X-Received: by 2002:a05:7300:d10e:b0:36f:a72d:29f with SMTP id
 5a478bee46e88-38570152da4mr32378747eec.34.1795972512808; 
 Sun, 29 Nov 2026 09:15:12 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm90456956eec.15.2026.11.29.09.15.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:15:12 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Brian Cain <brian.cain@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 v3 1/5] dump: fix e_ehsize in ELF core headers
Date: Sun, 29 Nov 2026 09:15:05 -0800
Message-Id: <20261129171509.686114-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: WizzBHmLpIq48aN6E4ttxkrZ4ZiyevWR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX+URL4aTBUMdJ
 vendgdZqnLdXx80YMlHocAI9gi2wTskyLSoT6w8+GDpeF7jNbZXrcrji7pIaunbxp8xQgXOQbnd
 ge4zSh/HaXQvbTyBj/EUWutt/AqTQylHXZCVz9z73M6iYgZdyjR1VxmmpQ1uxD2DFlPziARPYq/
 9uU/SvYzOEU5h3Rmdt4a9HGAvUd6rHyGhHQ118aK9b5KK5VHU4dXN/It4KHvRg3fdmzjh9w1IZZ
 ohByFzPx/cWlJSFIIpYcJcMfbpQkgpNarbTfEKz2bWVU42eerluZRSjJUUP/8QyFTl8wkcwf98W
 WAyVIaYS4R+IRUrEsfkVICGB7eWhbs6uzEWWRzsKJs7Nm60euH2ugVHHXkAsGH6QkQfkmVrIPdZ
 qpzJ6YHBYleSIXSnT4Z3KQhNI8HrWzi0q6D98/8mClT0SONvg0bIQwYOIUFFDXdEJq+OHi8qKMg
 Jpq/nKMJ1pCgZR1kVMQ==
X-Proofpoint-GUID: WizzBHmLpIq48aN6E4ttxkrZ4ZiyevWR
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0c5da2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=YYXFeDNx8urxxFB-_bQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfXw4hruUnIreZq
 +xUHnw5hJcDyW7WzGn6MgQmJlwRkgfjQi06QqKaab2CO9DCSqwb982UrLr1vS5dzYyBnGQbPv5R
 TBRRQ+4nbK+0UnXDlMB7qwNgoI4NXd8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

cHJlcGFyZV9lbGZ7MzIsNjR9X2hlYWRlcigpIHVzZWQgdGhlIHdyb25nIHNpemUgZm9yIHRoZSBl
bGZfaGVhZGVyLgoKZV9laHNpemUgZmllbGQgcmVhZHMgOCBvbiBhIHR5cGljYWwgaG9zdCBpbnN0
ZWFkIG9mIDUyLzY0IGZvciBFTEYzMiw2NC4KClVzZSBzaXplb2YoKmVsZl9oZWFkZXIpIGluc3Rl
YWQuCgpGaXhlczogNjcwZTc2OTk4YTZlICgiZHVtcDogU3BsaXQgZWxmIGhlYWRlciBmdW5jdGlv
bnMgaW50byBwcmVwYXJlIGFuZCB3cml0ZSIpClJldmlld2VkLWJ5OiBIZWxnZSBEZWxsZXIgPGRl
bGxlckBnbXguZGU+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1
YWxjb21tLmNvbT4KLS0tCiBkdW1wL2R1bXAuYyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kdW1wL2R1bXAuYyBi
L2R1bXAvZHVtcC5jCmluZGV4IDIzYWM2ODk5MDdhLi42YjU2ODUxNjk2MCAxMDA2NDQKLS0tIGEv
ZHVtcC9kdW1wLmMKKysrIGIvZHVtcC9kdW1wLmMKQEAgLTE1Nyw3ICsxNTcsNyBAQCBzdGF0aWMg
dm9pZCBwcmVwYXJlX2VsZjY0X2hlYWRlcihEdW1wU3RhdGUgKnMsIEVsZjY0X0VoZHIgKmVsZl9o
ZWFkZXIpCiAgICAgZWxmX2hlYWRlci0+ZV90eXBlID0gY3B1X3RvX2R1bXAxNihzLCBFVF9DT1JF
KTsKICAgICBlbGZfaGVhZGVyLT5lX21hY2hpbmUgPSBjcHVfdG9fZHVtcDE2KHMsIHMtPmR1bXBf
aW5mby5kX21hY2hpbmUpOwogICAgIGVsZl9oZWFkZXItPmVfdmVyc2lvbiA9IGNwdV90b19kdW1w
MzIocywgRVZfQ1VSUkVOVCk7Ci0gICAgZWxmX2hlYWRlci0+ZV9laHNpemUgPSBjcHVfdG9fZHVt
cDE2KHMsIHNpemVvZihlbGZfaGVhZGVyKSk7CisgICAgZWxmX2hlYWRlci0+ZV9laHNpemUgPSBj
cHVfdG9fZHVtcDE2KHMsIHNpemVvZigqZWxmX2hlYWRlcikpOwogICAgIGVsZl9oZWFkZXItPmVf
cGhvZmYgPSBjcHVfdG9fZHVtcDY0KHMsIHMtPnBoZHJfb2Zmc2V0KTsKICAgICBlbGZfaGVhZGVy
LT5lX3BoZW50c2l6ZSA9IGNwdV90b19kdW1wMTYocywgc2l6ZW9mKEVsZjY0X1BoZHIpKTsKICAg
ICBlbGZfaGVhZGVyLT5lX3BobnVtID0gY3B1X3RvX2R1bXAxNihzLCBwaG51bSk7CkBAIC0xODQs
NyArMTg0LDcgQEAgc3RhdGljIHZvaWQgcHJlcGFyZV9lbGYzMl9oZWFkZXIoRHVtcFN0YXRlICpz
LCBFbGYzMl9FaGRyICplbGZfaGVhZGVyKQogICAgIGVsZl9oZWFkZXItPmVfdHlwZSA9IGNwdV90
b19kdW1wMTYocywgRVRfQ09SRSk7CiAgICAgZWxmX2hlYWRlci0+ZV9tYWNoaW5lID0gY3B1X3Rv
X2R1bXAxNihzLCBzLT5kdW1wX2luZm8uZF9tYWNoaW5lKTsKICAgICBlbGZfaGVhZGVyLT5lX3Zl
cnNpb24gPSBjcHVfdG9fZHVtcDMyKHMsIEVWX0NVUlJFTlQpOwotICAgIGVsZl9oZWFkZXItPmVf
ZWhzaXplID0gY3B1X3RvX2R1bXAxNihzLCBzaXplb2YoZWxmX2hlYWRlcikpOworICAgIGVsZl9o
ZWFkZXItPmVfZWhzaXplID0gY3B1X3RvX2R1bXAxNihzLCBzaXplb2YoKmVsZl9oZWFkZXIpKTsK
ICAgICBlbGZfaGVhZGVyLT5lX3Bob2ZmID0gY3B1X3RvX2R1bXAzMihzLCBzLT5waGRyX29mZnNl
dCk7CiAgICAgZWxmX2hlYWRlci0+ZV9waGVudHNpemUgPSBjcHVfdG9fZHVtcDE2KHMsIHNpemVv
ZihFbGYzMl9QaGRyKSk7CiAgICAgZWxmX2hlYWRlci0+ZV9waG51bSA9IGNwdV90b19kdW1wMTYo
cywgcGhudW0pOwotLSAKMi4zNC4xCgo=

