Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0900E606A338
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YK2ozICl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWyF-0001Ut-Ao; Fri, 18 Dec 2026 07:21:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeWyC-0001RY-9a; Fri, 18 Dec 2026 07:21:56 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeWy9-0000xu-8M; Fri, 18 Dec 2026 07:21:55 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIC0C3s3775482; Fri, 18 Dec 2026 12:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=d52/xB
 R5xy49KNfsPnshOmQHpdrBFoqSHMmaDwxncZU=; b=YK2ozIClcgEq9l+5U8FLO/
 HiWfqIEcCZsgnilMonfIljD76VarFQWVNvQFpzUwwisZp6AiMVYhEyzb0UqUjfnV
 3O/+jwJYI34h2j7V5V8hzEPAwGPj1GZW2BUDwwxTf+wOOOTvPSd/2BWPP0C3WAIt
 9v/8NS0jxmtLJfoSNnJCiXnXXVWeeChp7FFlLfGVP2e9YpgM+hsRHacpL8NAFuJX
 P1qcoek4J8k4e27gHVGF/tXEZCqjC3C7AiKOJrym5jXM2uSIUXj66M2g1RLk71yb
 EScRYACWebKCAvnaOIXFMynJzC94Ycqe2uUxx9gHXpjH3YUsIw68BNs0d1L+0wqw
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyen0n10-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:21:48 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBnHcc2275170; Fri, 18 Dec 2026 12:21:47 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfj0qa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:21:47 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BICLj0S33948176
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 12:21:46 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9512B5805D;
 Fri, 18 Dec 2026 12:21:45 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 12BC058059;
 Fri, 18 Dec 2026 12:21:40 +0000 (GMT)
Received: from [9.39.17.103] (unknown [9.39.17.103])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 12:21:39 +0000 (GMT)
Message-ID: <3a576bc8-6386-4b4e-8f0f-fd922ad1a311@linux.ibm.com>
Date: Fri, 18 Dec 2026 17:51:37 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/4] tests/functional/ppc64: add pseries CPU hotplug
 test
To: Anushree Mathur <anushree.mathur@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Amit Machhiwal <amachhiw@linux.ibm.com>,
 Miles Glenn <milesg@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, misanjum@linux.ibm.com,
 Chinmay Rath <rathc@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
References: <20261124110030.30097-1-anushree.mathur@linux.ibm.com>
 <20261124110030.30097-2-anushree.mathur@linux.ibm.com>
Content-Language: en-US
From: Aniket Sahu <asahu1x@linux.ibm.com>
In-Reply-To: <20261124110030.30097-2-anushree.mathur@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/aT+ruVuBYPv
 M40FdUO2XmfSMypm2gWVhJox1NQnhs3Z5wdDXHfhtUwjtBHovF8JuCkDEpP4F1OrO49A6AxyRR4
 FNKngGX1Lrfbj/9tvH2ixfgziCEJgCs=
X-Proofpoint-GUID: 9b198F78VPi7ncnxDTCmKJIV1FbzRRbS
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b25255c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=NEAV23lmAAAA:8
 a=VnNF1IyMAAAA:8 a=haIunqGJvHtIXdWXy1oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QADIpL9A9SQjfM1SFS8vsWnE8sNYXx0b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2ep+gES7o/In
 /XXlI5JKwZryL7GaVglYUSiDProIi28irvnInZAFy7hDuKjMKmx5iT+BXVP34blSduokLiEoyJO
 cyXLJnzTZKZjSGv1WhTnHAJXcBvO0RTtKcnssTbOCfSYdGkyqliU9TMicWn7b0ByMWgaobc+HR3
 z8MsPwuf9SBiH6o5xyS6pNCTVz3Jd0OR6S6UzJZAL92H54RD/hu7fvE+wMlqp4/1egJH0hhmgGy
 eT0kI80seUsIkAF4jdTCHd/LgH/EN3wIeqkR8gu4jVQpNj0Yokdoepf2je5hRS6qgtVuol2KZZ0
 LmGl5t7P++qeZh0EmktcoMffflps9ORpu+dQ0ovAZR8KoVVuQllUSWm4xirXzgzm/Mgg5AZB1Bu
 eUhq53Mf9DHxur+TAFgTwoHznd1M0kWSEyw+LeXSG+WkcP1uqwD5Oo1WYWZMD9380boY8dWJVO0
 v3aAsCTqbiXzPyZgtVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047
Received-SPF: pass client-ip=148.163.156.1; envelope-from=asahu1x@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 24/11/26 4:30 PM, Anushree Mathur wrote:
> Add a functional test that exercises DLPAR (Dynamic Logical
> Partitioning) CPU hotplug and unplug on the pseries machine type.
>
> The pseries machine supports adding and removing CPU cores at runtime
> via RTAS calls made by the guest.  This test boots a minimal Linux
> kernel with a single core (-smp 2,threads=2,cores=1,maxcpus=4), then
> uses QMP device_add to attach a second core, verifies the guest sees
> it via /sys/devices/system/cpu/online, and then removes it again.
>
> The CPU driver name is detected dynamically via query-hotpluggable-cpus
> so the test remains correct when the default pseries CPU changes in a
> future QEMU release (e.g. power10 -> power11).
>
> Two variants are provided:
>    - test_pseries_cpu_hotplug_tcg: runs under TCG on any host arch.
>    - test_pseries_cpu_hotplug_kvm: runs under KVM on ppc64le hosts with
>      kvm-hv loaded; skipped automatically elsewhere.  An explicit
>      /proc/modules check for kvm_hv is added because on ppc64le the base
>      kvm module can create /dev/kvm without kvm-hv, which would cause the
>      test to error rather than skip.
>
> x-vof=on is intentionally NOT used: VOF skips the SLOF firmware path
> that sets up the RTAS event interrupt, causing CPU hotplug events to be
> silently dropped by the guest kernel.
>
> Signed-off-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
> ---
> v3: put the -smp option on its own line in the comments and use plain
> ASCII instead of arrows; added snapshot=on to the rootfs drive; bounded
> the wait loops (45 seconds) and report a failure message on timeout;
> wait for the QMP DEVICE_DELETED event after device_del.
>
>   tests/functional/ppc64/meson.build         |   2 +
>   tests/functional/ppc64/test_hotplug_cpu.py | 207 +++++++++++++++++++++
>   2 files changed, 209 insertions(+)
>   create mode 100755 tests/functional/ppc64/test_hotplug_cpu.py
>
> diff --git a/tests/functional/ppc64/meson.build b/tests/functional/ppc64/meson.build
> index cb3c745624..45468087cb 100644
> --- a/tests/functional/ppc64/meson.build
> +++ b/tests/functional/ppc64/meson.build
> @@ -2,6 +2,7 @@
>   
>   test_ppc64_timeouts = {
>     'fadump' : 480,
> +  'hotplug_cpu' : 480,
>     'hv' : 1000,
>     'mac99' : 120,
>     'openbsd' : 240,
> @@ -19,6 +20,7 @@ tests_ppc64_system_quick = [
>   tests_ppc64_system_thorough = [
>     'e500',
>     'fadump',
> +  'hotplug_cpu',
>     'hv',
>     'mac99',
>     'openbsd',
> diff --git a/tests/functional/ppc64/test_hotplug_cpu.py b/tests/functional/ppc64/test_hotplug_cpu.py
> new file mode 100755
> index 0000000000..57bcf9af63
> --- /dev/null
> +++ b/tests/functional/ppc64/test_hotplug_cpu.py
> @@ -0,0 +1,207 @@
> +#!/usr/bin/env python3
> +# Copyright (c) 2025 IBM Corporation
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +import platform
> +
> +from qemu_test import LinuxKernelTest, Asset
> +from qemu_test import exec_command_and_wait_for_pattern
> +
> +
> +class PseriesCpuHotplug(LinuxKernelTest):
> +    """
> +    Test DLPAR CPU hotplug/unplug on the pseries machine type.
> +
> +    The pseries machine implements the PAPR CPU hotplug protocol: the
> +    hypervisor presents Dynamic Reconfiguration Connectors (DRCs) to
> +    the guest, and the guest uses RTAS calls to accept or reject CPUs
> +    that are offered or withdrawn.
> +
> +    Topology used (passed as the -smp option):
> +        2,threads=2,cores=1,maxcpus=4
> +    This gives 1 active core (cpu0+cpu1 online) and room for a second
> +    one.  Hot-add core-id=2 and online goes from 0-1 to 0-3; hot-remove
> +    it and online goes back to 0-1.  Verified via
> +    /sys/devices/system/cpu/online.
> +
> +    Two variants are provided:
> +      * test_pseries_cpu_hotplug_tcg - uses TCG, runs on any host arch.
> +      * test_pseries_cpu_hotplug_kvm - uses KVM, requires a ppc64le host
> +        with kvm-hv loaded; skipped automatically on other hosts.
> +    """
> +
> +    timeout = 480
> +
> +    # Buildroot image built for pseries (ppc64le little-endian paravirtual).
> +    ASSET_KERNEL = Asset(
> +        ('https://github.com/raphael502/qemu-ppc-boot/raw/refs/heads/main/'
> +         'buildroot/qemu_ppc64le_pseries-2023.11-8-gdcd9f0f6eb-20240104/'
> +         'vmlinux'),
> +        'fc20d5820ad83ed514ac5f88af7e2692d47ab7f36dab290cdb137d05b98502f5')
> +
> +    ASSET_ROOTFS = Asset(
> +        ('https://github.com/raphael502/qemu-ppc-boot/raw/refs/heads/main/'
> +         'buildroot/qemu_ppc64le_pseries-2023.11-8-gdcd9f0f6eb-20240104/'
> +         'rootfs.ext2'),
> +        '6fd31e2300e9921d1192aa5c997760fc8bc40a18513cc466c56902f72d61fd23')
> +
> +    def _boot_pseries(self, accel):
> +        """
> +        Boot pseries with 1 core present and room for a second core.
> +
> +        The -smp option used here:
> +            2,threads=2,cores=1,maxcpus=4
> +        gives us:
> +          * 1 active core  -> cpu0 + cpu1 (2 SMT threads)
> +          * 1 spare core slot that can be filled by device_add
> +
> +        accel must be 'tcg' or 'kvm'.
> +        """
> +        kernel_path = self.ASSET_KERNEL.fetch()
> +        rootfs_path = self.ASSET_ROOTFS.fetch()
> +
> +        self.set_machine('pseries')
> +        # Do NOT use x-vof=on here: VOF skips the SLOF firmware path that
> +        # sets up the RTAS event interrupt (epow/check-exception).  Without
> +        # SLOF, the guest kernel's pseries_hp_wq workqueue is never triggered
> +        # and CPU hotplug RTAS events are silently dropped.
> +        if accel == 'tcg':
> +            self.vm.add_args('-accel', 'tcg,thread=multi')
> +        else:
> +            self.vm.add_args('-accel', 'kvm')
> +        self.vm.add_args('-smp', '2,threads=2,cores=1,maxcpus=4')
> +        self.vm.add_args('-m', '512M')
> +        self.vm.set_console()
> +        # snapshot=on keeps the cached rootfs asset unmodified
> +        self.vm.add_args(
> +            '-drive',
> +            f'file={rootfs_path},if=scsi,index=0,format=raw,snapshot=on')
> +        self.vm.add_args(
> +            '-kernel', kernel_path,
> +            '-append', 'root=/dev/sda console=hvc0 rootwait printk.time=0',
> +        )
> +        self.vm.launch()
> +        self.wait_for_console_pattern('buildroot login:')
> +        exec_command_and_wait_for_pattern(self, 'root', '#')
> +
> +    def _get_hotplug_cpu_driver(self):
> +        """
> +        Return the spapr-cpu-core driver name for an empty hotplug slot.
> +
> +        query-hotpluggable-cpus lists all possible CPU slots; entries
> +        without a 'qom-path' key are currently empty.  The 'type' field
> +        of any empty slot gives the driver name to pass to device_add.
> +        This avoids hard-coding a CPU version string (e.g.
> +        'power11_v2.0-spapr-cpu-core') that would break when the default
> +        pseries CPU changes in a future QEMU release.
> +        """
> +        cpus = self.vm.cmd('query-hotpluggable-cpus')
> +        for entry in cpus:
> +            if 'qom-path' not in entry:
> +                return entry['type']
> +        self.fail('No empty hotpluggable CPU slot found')
> +
> +    def _do_cpu_hotplug(self):
> +        """
> +        Shared hotplug/unplug logic, called after the guest has booted.
> +
> +        Confirms cpu0+cpu1 are online, hot-adds a second core (cpu2+cpu3),
> +        verifies they come online, hot-removes the core, and verifies they
> +        go offline.  Finishes with a clean guest poweroff.
> +        """
> +        # Confirm initial state: cpu0 and cpu1 online, cpu2 offline/absent.
> +        # Use /sys/devices/system/cpu/online which lists only truly online
> +        # CPUs - sysfs cpu dirs exist for possible CPUs too so ls is wrong.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            'cat /sys/devices/system/cpu/online',
> +            '0-1',
> +        )
> +
> +        # Detect the correct driver for the empty hotplug slot dynamically
> +        # so the test works regardless of which CPU version pseries defaults
> +        # to (power10, power11, etc.).
> +        driver = self._get_hotplug_cpu_driver()
> +
> +        # Hot-add core at core-id=2 (supplies threads cpu2 and cpu3 in SMT-2).
> +        # With threads=2 the available hotplug slot is core-id=2.
> +        self.vm.cmd(
> +            'device_add',
> +            driver=driver,
> +            id='hotcpu1',
> +            **{'core-id': 2},
> +        )
Nit: Perhaps you can think of dynamically adding the core-id instead of 
hardcoding it to 2, so that later down the line if the topology changes 
then the test logic doesn't need to be changed.
> +
> +        # Poll (for up to 45 seconds) until cpu2+cpu3 are online.  The
> +        # sentinel is built using a shell variable (echo hotplug_cpu_$R)
> +        # so the full strings 'hotplug_cpu_done' and 'hotplug_cpu_timeout'
> +        # never appear in the command text.  This avoids a false match on
> +        # the shell's echo of the typed command, which
> +        # exec_command_and_wait_for_pattern scans before any output arrives.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            'for i in $(seq 1 90); do'
> +            ' [ "$(cat /sys/devices/system/cpu/online)" = "0-3" ] && break;'
> +            ' sleep 0.5; done;'
> +            ' if [ "$(cat /sys/devices/system/cpu/online)" = "0-3" ];'
> +            ' then R=done; else R=timeout; fi; echo hotplug_cpu_$R',
> +            'hotplug_cpu_done',
> +            failure_message='hotplug_cpu_timeout',
> +        )
> +
> +        # Hot-remove the core and wait for QEMU to confirm it is gone.
> +        self.vm.cmd('device_del', id='hotcpu1')
> +        event = self.vm.event_wait(
> +            'DEVICE_DELETED',
> +            timeout=60.0,
> +            match={'data': {'device': 'hotcpu1'}},
> +        )
> +        self.assertIsNotNone(event, 'DEVICE_DELETED not received for hotcpu1')
> +
> +        # Poll (for up to 45 seconds) until the guest sees the core gone.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            'for i in $(seq 1 90); do'
> +            ' [ "$(cat /sys/devices/system/cpu/online)" = "0-1" ] && break;'
> +            ' sleep 0.5; done;'
> +            ' if [ "$(cat /sys/devices/system/cpu/online)" = "0-1" ];'
> +            ' then R=done; else R=timeout; fi; echo unplug_cpu_$R',
> +            'unplug_cpu_done',
> +            failure_message='unplug_cpu_timeout',
> +        )
> +
> +        exec_command_and_wait_for_pattern(self, 'poweroff', '#')
> +        self.vm.wait()
> +
> +    def test_pseries_cpu_hotplug_tcg(self):
> +        """Hot-add then hot-remove a CPU core on pseries using TCG."""
> +        self.require_accelerator('tcg')
> +        self._boot_pseries('tcg')
> +        self._do_cpu_hotplug()
> +
> +    def test_pseries_cpu_hotplug_kvm(self):
> +        """Hot-add then hot-remove a CPU core on pseries using KVM.
> +
> +        Requires a ppc64le host with kvm-hv loaded; skipped automatically
> +        on other hosts.
> +        """
> +        self.require_accelerator('kvm')
> +        # On ppc64le the base kvm module can be loaded (and /dev/kvm created)
> +        # without kvm-hv, so checking /dev/kvm alone is not sufficient.
> +        # Verify that kvm_hv is actually present in /proc/modules.
> +        # This check is ppc64-specific; other arches (x86, arm, ...) use
> +        # different KVM modules and rely solely on /dev/kvm.
> +        if platform.machine() in ('ppc64le', 'ppc64'):
> +            try:
> +                with open('/proc/modules', encoding='utf-8') as f:
> +                    if not any(line.split()[0] == 'kvm_hv' for line in f):
> +                        self.skipTest('kvm-hv module is not loaded')
> +            except OSError:
> +                pass
> +        self._boot_pseries('kvm')
> +        self._do_cpu_hotplug()
> +
> +
> +if __name__ == '__main__':
> +    PseriesCpuHotplug.main()
Other than that, looks good. Please feel free to add:

Reviewed-by: Aniket Sahu <asahu1x@linux.ibm.com>

