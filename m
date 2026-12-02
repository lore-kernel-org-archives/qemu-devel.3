Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FF6606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4kOABa2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5ShVrFT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrk4-0001tW-Sy; Wed, 02 Dec 2026 16:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrje-0001rm-Cj
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:19:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrjZ-0000qQ-HW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:19:27 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGtCL1854414
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:19:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8rH43Z9Z9k2fbxqOoN+Qv4nbn9Z5CyaX7J9VyGLz7fc=; b=h4kOABa2TR11ZImm
 K/oKm/0LmCxj38scKbGgJkxwQYlIK6dSlkTvb3IpsMzvveWRalJIYdUCr0LdjsW1
 HtxQ7QxEyEvzYpJRiJbxUeWaOymSQeJ5skoXQ1dsm9r9sbwuRcVoLLoT1RKTgQ+A
 0VVA6fKgWtYUwR9hyAhJUhHQGDdFj+ppmDpQ9T022IE8kneidIxoZ4KKnaMRj4er
 hXMOlqV4S8VDTItHrEertfr0c6jnwSoOv4U6Tj7Fq9RutyOmDORFigypX7eQJRyo
 X8/kP+Ui+lRk9cXkh96/AF7F9fEU5jJ1GZ3mmDKuyRVvujbfcrd8dSiuRl/bQ9pF
 r+YPGQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtekw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:19:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17564801eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796246362; x=1796851162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8rH43Z9Z9k2fbxqOoN+Qv4nbn9Z5CyaX7J9VyGLz7fc=;
 b=D5ShVrFTPy7T5pfcsw3v29lpzhmzei+BGhwnmymzsbOQ0g7Uw2hdyRRDsF5FquW1m7
 sYB9uHjAnP7AhtUm3j+bRE6W2bYcSPyXs3L8cQX60qM9zGsR6PjjSbb0WpLvBZMbL0He
 u2uVdDHwG5XGqBZfT1kftqHUBwhWmvhRHSIxhrXbthsmhp3H3toH+GH/0yAPQhhQ44vE
 TBLFlPowW1Rl0lGZRTyfNaYjPaRj5fQo7b4c9zE8Ou69BWW8uSzKQMHwWNOHl74G8QrX
 s3KfYPgdXC9snAMFLGLKuftuYrNH5iWujwr4N6F00U81k+nTU+6MOywF5TbP4fmIC/pf
 7b/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246362; x=1796851162;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8rH43Z9Z9k2fbxqOoN+Qv4nbn9Z5CyaX7J9VyGLz7fc=;
 b=qBG7EyGcov3LQt9xsgDV0aFsB85eZVX3+CvHTQWdBQJ266QrkT1dyMvhAPNmSkuQzW
 yoJnqLHPwJcEKVG9wnKfJtaHtnAylCc4auKZkmkkU9WriZV06T0IA5GQEb1OwdC05IDa
 5OobX9nZWQARf7tgTUWYUif/WqQAlIEcedo3N84lrjy2pN+M8kFaZ0KLQpIaaxypRYMB
 RGDxK7vAqalKCyiTKpVkOltlylqT+AF+ymdgGeqi67eJb6ooZ8smid9OCDq/2qOkIqfq
 8QyzRGzIUWHnuEmqHeKIyITBTPT+QDgsDQjzmCJviU9Fqymr/Jr3cIxZ4/SlK08a77Ks
 DBxA==
X-Forwarded-Encrypted: i=1;
 AL+hErFotklGeVk/FGTM7DRqTQ1tUOJOAZvS9R/8GpAhIXiLjFCGr9tH3PrRi4RkPdxMQweZt7FgEnTM6skR@nongnu.org
X-Gm-Message-State: APuU4Z+roxAW2x491YEfGUFS4uKh2cmXd+EANL199syxnG/tK+L/0Oym
 e+0TyToD3Qo5F6MqqJAvcHtg/RsXBPpHRB0q4KQxjFhIuCUX3tqznWieuFmwHg3aRFgZrY1o2ra
 +hwwHZ4ZRJ7ePKitq4lH1fp1GtoL1bLXYfBtb8tHzRx9fzAHKHAdRK2++bA==
X-Gm-Gg: AZFdTZdaNP27VD+sKiFjBUHKBv2YylQnWMLzP47zwU+TKH+4BxMpcwMDvLC7Ev3GqdG
 rh1lky5L84OAxoeM2MQelBrf4t38TLhyFzJnYQQTPeSMPaLSRIjoiXjDRT569aGQVj2keKjtk9Z
 nsX0U8HFU7a83hCgFXzW4lfo3vnESgdk9KB0DWJBK5WXIWYMUuVK+AxlllD+miptaqroGCOfnYE
 P0mMl59EhPMoQ+Nfl2jd4OY5hhTS1mK+r5W7n6h9/GPMPqC+iL95UXZziYm51JIKkxXoPqKSRNq
 +v8u6y2C7Gy9HRWNPJxdMCgbTklGFQmdgRuZCPy4b49PJ/jKBvdTblSJlu4AZBh98vE8wp2mZ6d
 XOoxzbtVZ7C60EE6+7scQYqT/QIs6xrWnRljTGk+eFcLnXo1Bat2m++7PiV5eEa8TQpVItAB7mF
 qDX3nAYgvTxrvRDNpQ1zgNjO6mtmpn0F8m6MqWjoyujA==
X-Received: by 2002:a05:7300:e9cc:20b0:387:302d:de54 with SMTP id
 5a478bee46e88-387302ddfcamr4385274eec.5.1796246361859; 
 Wed, 02 Dec 2026 13:19:21 -0800 (PST)
X-Received: by 2002:a05:7300:e9cc:20b0:387:302d:de54 with SMTP id
 5a478bee46e88-387302ddfcamr4385252eec.5.1796246361154; 
 Wed, 02 Dec 2026 13:19:21 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567daaf70sm120803270eec.28.2026.12.02.13.19.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:19:20 -0800 (PST)
Message-ID: <33220a76-7f8a-4f97-af64-dad25b0b08db@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:19:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] whpx: i386: fixes for QEMU 11.2-rc2
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>
References: <20261125150952.48332-1-mohamed@unpredictable.fr>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125150952.48332-1-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: HNWpBCiHV4mgspqPb1wIEb-XPrD2BRMY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXwpQfc+VhcnB+
 uJ+1ZZg/wqanMDLcS5+FVpCK8+dBVf2mavOx5wVmLRHpnaTQY2aRdrSgkxFzV6gdlW6ARHByN3N
 41dUUbZ5BcITurL7A9AQp9I3mgmtt1s=
X-Proofpoint-GUID: HNWpBCiHV4mgspqPb1wIEb-XPrD2BRMY
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b108b5a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=igvREeNUkPponNGPRFsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXwBd0rFB9VQ3y
 xqCRO3QG5b+AJcnnH6hpyW4v/QNQYTnzGWEpuNdvItR5Su0BrqCVmOzHrDlM3ikJk8k9B7DxB8r
 67PS+jaF+Ns1K6T5k44lf7MNJVzDNd6SahaXVUvFkiebbmrj/8arFrMW//0zUFkoYA5jhObYbHb
 XLJGrG+SsIe6hJDcMvlDzpFcbwLkKb2mFKG/Fp2RjlL1vLJvnSY4jpB6AGGnt5pTaiC4vsUK9HH
 EyoiLbpTUWaTsYlvXkN4LI4U2QDQFtjaCo3BOYpC6xS7yK8AAoLufsGwcZpVqFGL7aWI/bw1M4h
 VdpXvJLL06RHR7ZCMmmb5lfsEYukDXGqf9uZ6qqxBmDfWW469YmnK2eGa2kqYox4ePWe+bI5Dpd
 XMYwWNNsdWvqtb8/wb60tfQ3Vau/iD8/VFCLOu9/AowZ0r/LgmHzHzrFFgCCu88wBch/E4BdTYa
 tHKawj18lPo0wdgJPFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020084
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mohamed,

On 11/25/2026 7:09 AM, Mohamed Mediouni wrote:
> These need a review and should be there before release.
> 
> Mohamed Mediouni (2):
>   whpx: i386: only do partition reset when exposed
>   whpx: i386: make nested virtualisation init failure non-fatal
> 
>  target/i386/whpx/whpx-all.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 

for the series:
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Let's fix that to help msys folks.

Regards,
Pierrick

