Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E8A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 14:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AfdiX2je;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hLXOeyrq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=emLmto6R;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fi+qMc1e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tAtAphEAeQ5jQc0sv3gsBCKd9n+GnP0UX0ocO86sZHA=; b=AfdiX2jeG2g4qvDp4L6EFdm/Yb
	KYulfWIbXjoLbG5y2zija+jHdL3cRc9yDHzbZBzOvGnpleYcF3FeytjiW/sUrUltCr45u72kSwNj7
	dZ2UONqkjMPUt39rBOV/b2Us9WNSCVLjUe1kZW8JN4XPwD2RmMrM2ueG+wqXbJ6igaGI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhoth-000000002WD-0uAj;
	Sun, 27 Dec 2026 14:06:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhotf-000000002W6-3v7A
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 14:06:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=inI5sKn2VmunmhoWgRsi49YdM0v8gmm5ntWbTukOqoc=; b=hLXOeyrqE30DqG3vCR57JA2gSD
 LQN+NQcaRzc24brh7yismXS7k7U1wM5IuO4rIGSAoLKZQruDn9KQDS3sithkg2tS9RaRRVmIUdhuq
 Ku7TsErUpY4jDByRojqPr1EWn7+dt1EmGcqqhRdxu7Zs9Ki2sPLjNhxdPCh/XNKD4+FI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=inI5sKn2VmunmhoWgRsi49YdM0v8gmm5ntWbTukOqoc=; b=emLmto6RucnIBZimxT2oK+KPqY
 8QIRGBwMMuNBI4062dGmU5bjcvmKGqkW8w9ndmKV/AVG8o/qJAQNFo/Cz7nEyY1MiujQPj7WMS2ap
 FxvurSIwE11fNC1wtWkBawsToYRy79t0mO7s6AWp/t0DOCgc8MA5ZuWqKWXxZV/wO1vM=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhote-0000000047b-27rq for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 14:06:51 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so38049525e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798380404; x=1798985204; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=inI5sKn2VmunmhoWgRsi49YdM0v8gmm5ntWbTukOqoc=;
 b=Fi+qMc1eRQg4ZsPnwpCIb9+l+DH/52y9WT5/BUUFuitHFv1JiKUP4CQ1RuSxz6PCTo
 GXA8g//D8r7TVm5YsEYv2f0ZxWbn57beBPSU1X2Trv1ZYUKmLalVd94rMiNmI8sQWBVE
 tLjn54qBqfxJTHSlXKg0rRTZEbc5gx0m0leuzv9Fn1bU5Ub6IMR8i35V1yVIHK7GWgH+
 43jo+ztNMiJDUFBA2+XnE+jMh/OYjAKvJEBsyXwzqGul86NRKMLy7s1yfykTWLB1gX1O
 OkglSTRSl6Gv1MToEfXdV/W3iCphmEi6OdZGBsMxfAg7MY8GssHnV3YhcEOQUq6VVe1p
 7yaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380404; x=1798985204;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=inI5sKn2VmunmhoWgRsi49YdM0v8gmm5ntWbTukOqoc=;
 b=ChGc3Wa5DbgT4pUXnah/KYRoCvhE2jXVotarkMDtd7g+sIlEzZx+Yeg5xiayentKnq
 F22kvVWLFdu2NCQvjrbUIDoaFOmAp9B1IlfwO5mirYMf7I/Qw81j2rYY4ibcP5DyFDCj
 gb5vM1nAG1PT36v9GHo319x8D15ECvLQhljdT6cMr+zKiNBzdqwTKb3vS+CN9wox3XOV
 rTGjQo2YN/1SG8eFq8W+Adq9mR0kGD2CvQSkPNrYyI87RppcWHZBKVDGtFBOYGupiqlh
 6PtrCBncfPy6jWe4cnE5zkJJNo4j2TywRtCMzVo317Dn9y/REgntaqI4V6p8/kKXE9g/
 rUYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHo4PTW+ZlTwJMqmKljCmEO1TFwJ0BA4DXDmSCvbwdo0Pv11hBfHfAR0xaNVjcPge3vLBI8Hvp7UiBySok5@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH5zcmhU1K8BjHSLi07SZtfq18v8x9RFbvK2DPlAHWWL6GcCggt
 kkPrOW19HUm+esXgTk+MBiqYcRJTgsnMbn5RJdgsh5zUoAWEz0xRmv2DLTau7Usf8abpz5yu9BI
 yUW2twKW0chlocUwrCZsJs2J37LPa6dXdF8LRvMUSKdjX/ob3h+LVubdD9qngkUThEtIHSP7J0L
 Zl14uPSg==
X-Gm-Gg: AZFdTZf4RCmPvD/8criqgRNUFCsj8SE7MlHoHIRzPxZqVfjsWb/yZzd36uVtqXTAwDU
 U07u8gWkGk0ybp00mF5roKUMJxm1OxWaJXviVRr8qvqgIKfI4IYweBRldweCgb+Ch4K9nhXshFJ
 4kT61tYP71PmFcAqttB5UdpwDhEU01uVM+hMun59IBMPz4J6Pc+kkqFuIRkszsDseTnHm+K4M74
 MYPUTTWyZsJ2q4GzP8Lsic+YeyGhG6VAA3j2m9yXFpKfvK+Bez1DMo6AocKx/LCO/exvuxYOuE3
 nI1gakfMSgjyzALDMC1mvVPUkT2PEiiaEYmCP937gvvJ53Ah8jg5u6kaKvzx+xtFh8rDqxo9LmJ
 Ks1KTR3p+YWQ1b4xzmASSFYXvh7S4ZU+tBHtPe/Unx2BbMcp93xceAJ2LVnsUw4XTxXF93aZ9Fz
 Xn4z+Db0A/LpoROqcXzdN+SKlLXSncx2n0dRpIoG8vqw4EcCfIndh2NFIoMSkaScA8FU8vK08BF
 4H6lbbmealaJagFOdGK+p/KFFnfr/OLTLyUyuh0jCX/PILEAg2Pq2vFkeMmxeKRv9U1FtoqWOkp
 HU29/PeyjuybCFCMOf6PfYSmOsS07nmKYHrJZjWPrQmoBzpganyeWppo0gdEDWEX4PYG32ivGst
 acZcrW9J5b6IpLd/dyqgJs2ur2xoJjW7Mdp8diXB0APmpIX4af+3lBIEMdllu8xeaFJig7rIGSq
 q2ZqqJkjTDFITV0I+GiDHDMe6O104XP8wGK71rww==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bdcf8d6685mr287363525e9.23.1798380403562; 
 Sun, 27 Dec 2026 06:06:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm634000865e9.11.2026.12.27.06.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:06:43 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 14:06:42 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f4de514121b53cdce4b5b06fa5572ccd76263038
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 14:06:42 +0000
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4158bca63569785092baff6982f2f098e6209c27-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhote-0000000047b-27rq
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8030123113702441620=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8030123113702441620==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JxJYvIN2Cmw="; charset=UTF-8

--JxJYvIN2Cmw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Camilo Andr=C3=A9s Mend=
oza Pava=2E

Selva Nair has posted comments on this change by Camilo Andr=
=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?u=
sp=3Demail )

Change subject: init: do not overflow the remote index with "=
remote SKIP n"
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 3: Code-Review+2

(1 comment)

Patchset:

PS3: 
Looks good=2E
=
BTW, signed-off is missing=2E



-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit-Change-Number=
: 2493
Gerrit-PatchSet: 3
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <ca=
milomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-=
Date: Sun, 27 Dec 2026 14:06:42 +0000
Gerrit-HasComments: Yes
Gerrit-Has-La=
bels: Yes

--JxJYvIN2Cmw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Camilo Andr=C3=A9s Mendoza Pava=2E </p>=

<p>Selva Nair has posted comments on this change by Camilo Andr=C3=A9s Men=
doza Pava=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: =
inline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-=
Review +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2493?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2493?tab=3Dcomments&amp;usp=3Demail">Patch Se=
t #3:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap=
: break-word;">Looks good=2E<br>BTW, signed-off is missing=2E</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd=
119 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2493 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Ed=
ev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Sun, 27 Dec 2026 14:06:42 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-=
Has-Labels: Yes </div>

</body></html>
--JxJYvIN2Cmw=--


--===============8030123113702441620==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8030123113702441620==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8030123113702441620==--

